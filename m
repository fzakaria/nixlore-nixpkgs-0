From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Wed, 06 May 2026 19:59:59 +0000
Message-ID: <444673.c4391612127@nixpkgs.nixlore.dev>
In-Reply-To: <444673@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#issuecomment-4391612127
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444673`
Commit: `440d3b158b18b167ec06630a5ab5ea240c918394`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- canaille
- canaille.dist

  :white_check_mark: 15 packages built:

- fittrackee
- fittrackee.dist
- nixpkgs-manual
- python313Packages.dramatiq-abort
- python313Packages.dramatiq-abort.dist
- python313Packages.flask-dramatiq
- python313Packages.flask-dramatiq.dist
- python313Packages.periodiq
- python313Packages.periodiq.dist
- python314Packages.dramatiq-abort
- python314Packages.dramatiq-abort.dist
- python314Packages.flask-dramatiq
- python314Packages.flask-dramatiq.dist
- python314Packages.periodiq
- python314Packages.periodiq.dist

---

Error logs: `x86_64-linux`

canaille
<pre>FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_uri_fragments[memory] - assert {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;} == {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;}
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_uri_fragments[sql:postgresql] - assert {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;} == {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;}
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_uri_fragments[sql:sqlite] - assert {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;} == {&#x27;error&#x27;: &#x27;in...direct_uris&#x27;&quot;}
FAILED tests/oidc/test_errors.py::test_missing_client_id[ldap] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_missing_client_id[memory] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_missing_client_id[sql:postgresql] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_missing_client_id[sql:sqlite] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_invalid_client[ldap] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_invalid_client[memory] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_invalid_client[sql:postgresql] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_errors.py::test_invalid_client[sql:sqlite] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_jwks[ldap] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 201)
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_jwks[memory] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 201)
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_jwks[sql:postgresql] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 201)
FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_jwks[sql:sqlite] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 201)
FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[ldap] - assert {&#x27;error&#x27;: &#x27;in...used before.&#x27;} == {&#x27;error&#x27;: &#x27;in... claim &#x27;jti&#x27;&quot;}
FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[memory] - assert {&#x27;error&#x27;: &#x27;in...used before.&#x27;} == {&#x27;error&#x27;: &#x27;in... claim &#x27;jti&#x27;&quot;}
FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[sql:postgresql] - assert {&#x27;error&#x27;: &#x27;in...used before.&#x27;} == {&#x27;error&#x27;: &#x27;in... claim &#x27;jti&#x27;&quot;}
FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[sql:sqlite] - assert {&#x27;error&#x27;: &#x27;in...used before.&#x27;} == {&#x27;error&#x27;: &#x27;in... claim &#x27;jti&#x27;&quot;}
==== 28 failed, 3717 passed, 85 skipped, 2412 warnings in 102.82s (0:01:42) ====</pre>
