From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-ldap: fix build failure `aarch64-darwin`; python3Packages.ldappool: fix build on aarch64-darwin
Date: Sat, 24 Oct 2026 02:12:12 +0000
Message-ID: <577659.c6378604574@nixpkgs.nixlore.dev>
In-Reply-To: <577659@nixpkgs.nixlore.dev>
References: <577659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577659#issuecomment-6378604574
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577659`
Commit: `7b191cbc27bdb1e4a0fbb712ed1405be72d821c9`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- oncall
- odoo19

  ❌ 1 package failed to build:

- canaille

  ✅ 26 packages built:

- autofs5
- conpass
- ldapmonitor
- freeipa
- python313Packages.ldappool
- python313Packages.sss
- python313Packages.python-ldap
- python313Packages.django-auth-ldap
- python314Packages.ldappool
- python314Packages.python-ldap
- python314Packages.django-auth-ldap
- silenthound
- sssd
- python314Packages.flask-simpleldap
- adenum
- odoo18
- python314Packages.sss
- python313Packages.flask-simpleldap
- calibre-web
- python313Packages.dogtag-pki
- powerdns-admin
- python314Packages.dogtag-pki
- mediagoblin
- mealie
- weblate
- tandoor-recipes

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
- python314Packages.python-ldap
- python314Packages.sss
- silenthound
- sssd
- python313Packages.django-auth-ldap
- python314Packages.django-auth-ldap
- python313Packages.dogtag-pki
- odoo18
- adenum
- python313Packages.ldappool
- powerdns-admin
- calibre-web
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
- python314Packages.dogtag-pki
- python314Packages.python-ldap
- python314Packages.ldappool
- silenthound
- ldapmonitor
- python314Packages.flask-simpleldap
- python313Packages.python-ldap
- python313Packages.dogtag-pki
- python313Packages.ldappool
- python313Packages.flask-simpleldap
- adenum
- python314Packages.django-auth-ldap
- python313Packages.django-auth-ldap
- powerdns-admin
- calibre-web
- mediagoblin
- tandoor-recipes
- mealie

---

canaille
<pre>FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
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
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[ldap] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[memory] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[sql:postgresql] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[sql:sqlite] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
==== 32 failed, 3866 passed, 85 skipped, 3308 warnings in 96.53s (0:01:36) =====</pre>

---

canaille
<pre>FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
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
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[ldap] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[memory] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[sql:postgresql] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[sql:sqlite] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
==== 32 failed, 3866 passed, 85 skipped, 3308 warnings in 99.82s (0:01:39) =====</pre>
