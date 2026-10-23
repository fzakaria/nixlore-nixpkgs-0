From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-ldap: fix build failure `aarch64-darwin`; python3Packages.ldappool: fix build on aarch64-darwin
Date: Fri, 23 Oct 2026 20:58:26 +0000
Message-ID: <577659.c6374608078@nixpkgs.nixlore.dev>
In-Reply-To: <577659@nixpkgs.nixlore.dev>
References: <577659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577659#issuecomment-6374608078
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577659`
Commit: `d0d2704eb1f5b4e7789d646b25d65619f09d0565`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- oncall
- odoo19

  ❌ 1 package failed to build:

- canaille

  ✅ 26 packages built:

- autofs5
- ldapmonitor
- conpass
- python313Packages.dogtag-pki
- python313Packages.ldappool
- python313Packages.python-ldap
- adenum
- python313Packages.sss
- freeipa
- python314Packages.ldappool
- python314Packages.python-ldap
- python314Packages.sss
- python313Packages.django-auth-ldap
- silenthound
- python314Packages.flask-simpleldap
- python314Packages.django-auth-ldap
- sssd
- odoo18
- powerdns-admin
- python313Packages.flask-simpleldap
- calibre-web
- python314Packages.dogtag-pki
- mealie
- mediagoblin
- tandoor-recipes
- weblate

---
### `aarch64-linux`

  ⏩ 2 packages marked as broken and skipped:

- oncall
- odoo19

  ❌ 1 package failed to build:

- canaille

  ✅ 26 packages built:

- conpass
- ldapmonitor
- autofs5
- python313Packages.flask-simpleldap
- python313Packages.python-ldap
- python313Packages.sss
- freeipa
- python314Packages.dogtag-pki
- python314Packages.flask-simpleldap
- python314Packages.ldappool
- python314Packages.sss
- silenthound
- sssd
- python313Packages.django-auth-ldap
- python314Packages.django-auth-ldap
- python313Packages.dogtag-pki
- adenum
- python313Packages.ldappool
- odoo18
- calibre-web
- python314Packages.python-ldap
- powerdns-admin
- mealie
- mediagoblin
- tandoor-recipes
- weblate

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- oncall

  ✅ 19 packages built:

- conpass
- python314Packages.ldappool
- python314Packages.python-ldap
- silenthound
- python314Packages.dogtag-pki
- ldapmonitor
- python314Packages.flask-simpleldap
- python313Packages.python-ldap
- python313Packages.dogtag-pki
- python313Packages.flask-simpleldap
- python313Packages.ldappool
- adenum
- python314Packages.django-auth-ldap
- python313Packages.django-auth-ldap
- calibre-web
- powerdns-admin
- mediagoblin
- tandoor-recipes
- mealie

---

canaille
<pre>FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_get[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_get[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_get[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_get[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_update[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_update[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_update[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_update[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[ldap] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[memory] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[sql:postgresql] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[sql:sqlite] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
==== 32 failed, 3866 passed, 85 skipped, 3308 warnings in 363.49s (0:06:03) ====</pre>

---

canaille
<pre>FAILED tests/oidc/test_dynamic_client_registration_management.py::test_update[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_update[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_update[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[ldap] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[memory] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[sql:postgresql] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[sql:sqlite] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
==== 32 failed, 3866 passed, 85 skipped, 3308 warnings in 134.05s (0:02:14) ====</pre>
