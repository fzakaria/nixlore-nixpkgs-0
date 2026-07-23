From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 19:26:32 +0000
Message-ID: <544859.c5062478446@nixpkgs.nixlore.dev>
In-Reply-To: <544859@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#issuecomment-5062478446
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 544859`
Commit: [`af20e27935eaee7768cd8723b5cb9ec1de10f66b`](https://github.com/NixOS/nixpkgs/commit/af20e27935eaee7768cd8723b5cb9ec1de10f66b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af20e27935eaee7768cd8723b5cb9ec1de10f66b..pull/544859/head))
Merge: [`3d08909f61cd69e8c6c4cd2eb583a89f7cac335a`](https://github.com/NixOS/nixpkgs/commit/3d08909f61cd69e8c6c4cd2eb583a89f7cac335a)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/30031672324/attempts/1

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- netbox_4_4
- python313Packages.django-fsm
- python314Packages.django-fsm

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 8 packages failed to build:

- authentik
- glitchtip
- lasuite-docs
- netboxPlugins.netbox-custom-objects
- python313Packages.celery-redbeat
- python313Packages.pysfcgal
- python314Packages.celery-redbeat
- python314Packages.pysfcgal

  :white_check_mark: 184 packages built:

- froide
- froide-govplan
- inventree
- lasuite-drive
- lasuite-meet
- linkding
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- mailmanPackages.postorius
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python314Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python314Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python314Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python314Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python314Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python314Packages.netbox-topology-views)
- paperless-ngx
- pdfding
- peering-manager
- pretalx
- pretix
- python313Packages.deal
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-celery-beat
- python313Packages.django-countries
- python313Packages.django-dynamic-preferences
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-guardian
- python313Packages.django-i18nfield
- python313Packages.django-lasuite
- python313Packages.django-login-required-middleware
- python313Packages.django-mailman3
- python313Packages.django-mcp-server
- python313Packages.django-modelcluster
- python313Packages.django-oauth-toolkit
- python313Packages.django-otp-webauthn
- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-postgresql-netfields
- python313Packages.django-pydantic-field
- python313Packages.django-rest-auth
- python313Packages.django-rest-knox
- python313Packages.django-rest-polymorphic
- python313Packages.django-rest-registration
- python313Packages.django-structlog
- python313Packages.django-tables2
- python313Packages.django-taggit
- python313Packages.django-timezone-field
- python313Packages.django-two-factor-auth
- python313Packages.djangorestframework
- python313Packages.djangorestframework-api-key
- python313Packages.djangorestframework-camel-case
- python313Packages.djangorestframework-csv
- python313Packages.djangorestframework-dataclasses
- python313Packages.djangorestframework-guardian
- python313Packages.djangorestframework-jsonp
- python313Packages.djangorestframework-recursive
- python313Packages.djangorestframework-simplejwt
- python313Packages.djoser
- python313Packages.drf-extra-fields
- python313Packages.drf-flex-fields
- python313Packages.drf-jwt
- python313Packages.drf-nested-routers
- python313Packages.drf-orjson-renderer
- python313Packages.drf-pydantic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.drf-ujson2
- python313Packages.drf-writable-nested
- python313Packages.drf-yasg
- python313Packages.graphene-django
- python313Packages.icontract
- python313Packages.modelsearch
- python313Packages.mozilla-django-oidc
- python313Packages.nested-multipart-parser
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.permissionedforms
- python313Packages.pylddwrap
- python313Packages.pylint-django
- python313Packages.rules
- python313Packages.strawberry-graphql-django
- python313Packages.swh-auth
- python313Packages.swh-scanner
- python313Packages.swh-web-client
- python313Packages.vaa
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.deal
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-celery-beat
- python314Packages.django-countries
- python314Packages.django-dynamic-preferences
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-guardian
- python314Packages.django-i18nfield
- python314Packages.django-lasuite
- python314Packages.django-login-required-middleware
- python314Packages.django-mailman3
- python314Packages.django-mcp-server
- python314Packages.django-modelcluster
- python314Packages.django-oauth-toolkit
- python314Packages.django-otp-webauthn
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-postgresql-netfields
- python314Packages.django-pydantic-field
- python314Packages.django-rest-auth
- python314Packages.django-rest-knox
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-registration
- python314Packages.django-structlog
- python314Packages.django-tables2
- python314Packages.django-taggit
- python314Packages.django-timezone-field
- python314Packages.django-two-factor-auth
- python314Packages.djangorestframework
- python314Packages.djangorestframework-api-key
- python314Packages.djangorestframework-camel-case
- python314Packages.djangorestframework-csv
- python314Packages.djangorestframework-dataclasses
- python314Packages.djangorestframework-guardian
- python314Packages.djangorestframework-jsonp
- python314Packages.djangorestframework-recursive
- python314Packages.djangorestframework-simplejwt
- python314Packages.djoser
- python314Packages.drf-extra-fields
- python314Packages.drf-flex-fields
- python314Packages.drf-jwt
- python314Packages.drf-nested-routers
- python314Packages.drf-orjson-renderer
- python314Packages.drf-pydantic
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.drf-ujson2
- python314Packages.drf-writable-nested
- python314Packages.drf-yasg
- python314Packages.graphene-django
- python314Packages.icontract
- python314Packages.modelsearch
- python314Packages.mozilla-django-oidc
- python314Packages.nested-multipart-parser
- python314Packages.permissionedforms
- python314Packages.pylddwrap
- python314Packages.pylint-django
- python314Packages.rules
- python314Packages.strawberry-graphql-django
- python314Packages.swh-auth
- python314Packages.swh-scanner
- python314Packages.swh-web-client
- python314Packages.vaa
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- swh
- tandoor-recipes
- weblate

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- netbox_4_4
- python313Packages.django-fsm
- python314Packages.django-fsm

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 8 packages failed to build:

- authentik
- glitchtip
- lasuite-docs
- netboxPlugins.netbox-custom-objects
- python313Packages.celery-redbeat
- python313Packages.pysfcgal
- python314Packages.celery-redbeat
- python314Packages.pysfcgal

  :white_check_mark: 184 packages built:

- froide
- froide-govplan
- inventree
- lasuite-drive
- lasuite-meet
- linkding
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- mailmanPackages.postorius
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python314Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python314Packages.netbox-contract)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python314Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python314Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python314Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python314Packages.netbox-topology-views)
- paperless-ngx
- pdfding
- peering-manager
- pretalx
- pretix
- python313Packages.deal
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-celery-beat
- python313Packages.django-countries
- python313Packages.django-dynamic-preferences
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-guardian
- python313Packages.django-i18nfield
- python313Packages.django-lasuite
- python313Packages.django-login-required-middleware
- python313Packages.django-mailman3
- python313Packages.django-mcp-server
- python313Packages.django-modelcluster
- python313Packages.django-oauth-toolkit
- python313Packages.django-otp-webauthn
- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-postgresql-netfields
- python313Packages.django-pydantic-field
- python313Packages.django-rest-auth
- python313Packages.django-rest-knox
- python313Packages.django-rest-polymorphic
- python313Packages.django-rest-registration
- python313Packages.django-structlog
- python313Packages.django-tables2
- python313Packages.django-taggit
- python313Packages.django-timezone-field
- python313Packages.django-two-factor-auth
- python313Packages.djangorestframework
- python313Packages.djangorestframework-api-key
- python313Packages.djangorestframework-camel-case
- python313Packages.djangorestframework-csv
- python313Packages.djangorestframework-dataclasses
- python313Packages.djangorestframework-guardian
- python313Packages.djangorestframework-jsonp
- python313Packages.djangorestframework-recursive
- python313Packages.djangorestframework-simplejwt
- python313Packages.djoser
- python313Packages.drf-extra-fields
- python313Packages.drf-flex-fields
- python313Packages.drf-jwt
- python313Packages.drf-nested-routers
- python313Packages.drf-orjson-renderer
- python313Packages.drf-pydantic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.drf-ujson2
- python313Packages.drf-writable-nested
- python313Packages.drf-yasg
- python313Packages.graphene-django
- python313Packages.icontract
- python313Packages.modelsearch
- python313Packages.mozilla-django-oidc
- python313Packages.nested-multipart-parser
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-qrcode
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.permissionedforms
- python313Packages.pylddwrap
- python313Packages.pylint-django
- python313Packages.rules
- python313Packages.strawberry-graphql-django
- python313Packages.swh-auth
- python313Packages.swh-scanner
- python313Packages.swh-web-client
- python313Packages.vaa
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.deal
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-celery-beat
- python314Packages.django-countries
- python314Packages.django-dynamic-preferences
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-guardian
- python314Packages.django-i18nfield
- python314Packages.django-lasuite
- python314Packages.django-login-required-middleware
- python314Packages.django-mailman3
- python314Packages.django-mcp-server
- python314Packages.django-modelcluster
- python314Packages.django-oauth-toolkit
- python314Packages.django-otp-webauthn
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-postgresql-netfields
- python314Packages.django-pydantic-field
- python314Packages.django-rest-auth
- python314Packages.django-rest-knox
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-registration
- python314Packages.django-structlog
- python314Packages.django-tables2
- python314Packages.django-taggit
- python314Packages.django-timezone-field
- python314Packages.django-two-factor-auth
- python314Packages.djangorestframework
- python314Packages.djangorestframework-api-key
- python314Packages.djangorestframework-camel-case
- python314Packages.djangorestframework-csv
- python314Packages.djangorestframework-dataclasses
- python314Packages.djangorestframework-guardian
- python314Packages.djangorestframework-jsonp
- python314Packages.djangorestframework-recursive
- python314Packages.djangorestframework-simplejwt
- python314Packages.djoser
- python314Packages.drf-extra-fields
- python314Packages.drf-flex-fields
- python314Packages.drf-jwt
- python314Packages.drf-nested-routers
- python314Packages.drf-orjson-renderer
- python314Packages.drf-pydantic
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.drf-ujson2
- python314Packages.drf-writable-nested
- python314Packages.drf-yasg
- python314Packages.graphene-django
- python314Packages.icontract
- python314Packages.modelsearch
- python314Packages.mozilla-django-oidc
- python314Packages.nested-multipart-parser
- python314Packages.permissionedforms
- python314Packages.pylddwrap
- python314Packages.pylint-django
- python314Packages.rules
- python314Packages.strawberry-graphql-django
- python314Packages.swh-auth
- python314Packages.swh-scanner
- python314Packages.swh-web-client
- python314Packages.vaa
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- swh
- tandoor-recipes
- weblate

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 3 packages marked as broken and skipped:

- netbox_4_4
- python313Packages.django-fsm
- python314Packages.django-fsm

  :x: 5 packages failed to build:

- netboxPlugins.netbox-custom-objects
- python313Packages.celery-redbeat
- python313Packages.pysfcgal
- python314Packages.celery-redbeat
- python314Packages.pysfcgal

  :white_check_mark: 147 packages built:

- froide-govplan
- netbox (netbox_4_5)
- netboxPlugins.netbox-bgp (python314Packages.netbox-bgp)
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python314Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python314Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-plugin-prometheus-sd (python314Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-reorder-rack (python314Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python314Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- pdfding
- python313Packages.deal
- python313Packages.dj-rest-auth
- python313Packages.django-allauth
- python313Packages.django-celery-beat
- python313Packages.django-countries
- python313Packages.django-dynamic-preferences
- python313Packages.django-filingcabinet
- python313Packages.django-filter
- python313Packages.django-graphiql-debug-toolbar
- python313Packages.django-guardian
- python313Packages.django-i18nfield
- python313Packages.django-login-required-middleware
- python313Packages.django-mcp-server
- python313Packages.django-modelcluster
- python313Packages.django-oauth-toolkit
- python313Packages.django-otp-webauthn
- python313Packages.django-payments
- python313Packages.django-phonenumber-field
- python313Packages.django-pydantic-field
- python313Packages.django-rest-auth
- python313Packages.django-rest-knox
- python313Packages.django-rest-polymorphic
- python313Packages.django-rest-registration
- python313Packages.django-structlog
- python313Packages.django-tables2
- python313Packages.django-taggit
- python313Packages.django-timezone-field
- python313Packages.django-two-factor-auth
- python313Packages.djangorestframework
- python313Packages.djangorestframework-api-key
- python313Packages.djangorestframework-camel-case
- python313Packages.djangorestframework-csv
- python313Packages.djangorestframework-dataclasses
- python313Packages.djangorestframework-guardian
- python313Packages.djangorestframework-jsonp
- python313Packages.djangorestframework-recursive
- python313Packages.djangorestframework-simplejwt
- python313Packages.djoser
- python313Packages.drf-extra-fields
- python313Packages.drf-flex-fields
- python313Packages.drf-jwt
- python313Packages.drf-nested-routers
- python313Packages.drf-orjson-renderer
- python313Packages.drf-pydantic
- python313Packages.drf-spectacular
- python313Packages.drf-standardized-errors
- python313Packages.drf-ujson2
- python313Packages.drf-writable-nested
- python313Packages.drf-yasg
- python313Packages.graphene-django
- python313Packages.icontract
- python313Packages.modelsearch
- python313Packages.mozilla-django-oidc
- python313Packages.nested-multipart-parser
- python313Packages.netbox-bgp
- python313Packages.netbox-documents
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-routing
- python313Packages.permissionedforms
- python313Packages.pylint-django
- python313Packages.rules
- python313Packages.strawberry-graphql-django
- python313Packages.vaa
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python314Packages.deal
- python314Packages.dj-rest-auth
- python314Packages.django-allauth
- python314Packages.django-celery-beat
- python314Packages.django-countries
- python314Packages.django-dynamic-preferences
- python314Packages.django-filingcabinet
- python314Packages.django-filter
- python314Packages.django-graphiql-debug-toolbar
- python314Packages.django-guardian
- python314Packages.django-i18nfield
- python314Packages.django-login-required-middleware
- python314Packages.django-mcp-server
- python314Packages.django-modelcluster
- python314Packages.django-oauth-toolkit
- python314Packages.django-otp-webauthn
- python314Packages.django-payments
- python314Packages.django-phonenumber-field
- python314Packages.django-pydantic-field
- python314Packages.django-rest-auth
- python314Packages.django-rest-knox
- python314Packages.django-rest-polymorphic
- python314Packages.django-rest-registration
- python314Packages.django-structlog
- python314Packages.django-tables2
- python314Packages.django-taggit
- python314Packages.django-timezone-field
- python314Packages.django-two-factor-auth
- python314Packages.djangorestframework
- python314Packages.djangorestframework-api-key
- python314Packages.djangorestframework-camel-case
- python314Packages.djangorestframework-csv
- python314Packages.djangorestframework-dataclasses
- python314Packages.djangorestframework-guardian
- python314Packages.djangorestframework-jsonp
- python314Packages.djangorestframework-recursive
- python314Packages.djangorestframework-simplejwt
- python314Packages.djoser
- python314Packages.drf-extra-fields
- python314Packages.drf-flex-fields
- python314Packages.drf-jwt
- python314Packages.drf-nested-routers
- python314Packages.drf-orjson-renderer
- python314Packages.drf-pydantic
- python314Packages.drf-spectacular
- python314Packages.drf-standardized-errors
- python314Packages.drf-ujson2
- python314Packages.drf-writable-nested
- python314Packages.drf-yasg
- python314Packages.graphene-django
- python314Packages.icontract
- python314Packages.modelsearch
- python314Packages.mozilla-django-oidc
- python314Packages.nested-multipart-parser
- python314Packages.permissionedforms
- python314Packages.pylint-django
- python314Packages.rules
- python314Packages.strawberry-graphql-django
- python314Packages.vaa
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- tandoor-recipes
