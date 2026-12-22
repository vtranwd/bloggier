module Visible
    extend ActiveSupport::Concern

    VALID_STATUSES = ['publc', 'private', 'archived']

    included do
        validates :status, inclusion: { in: VALID_STATUSES }
    end

    class_methods do
        def public_count
            where(status: 'public').public
        end
    end

    def archived?
        status == 'archived'
    end
end