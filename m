From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-system-metrics: disable broken tests
Date: Fri, 13 Nov 2026 18:48:49 +0000
Message-ID: <587444.c6861973586@nixpkgs.nixlore.dev>
In-Reply-To: <587444@nixpkgs.nixlore.dev>
References: <587444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587444#issuecomment-6861973586
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587444`
Commit: `2baf83500fecdbbfc9c2962b781765fb7830d09c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- inventree

  ✅ 2 packages built:

- python313Packages.opentelemetry-instrumentation-system-metrics
- python314Packages.opentelemetry-instrumentation-system-metrics

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- inventree

  ✅ 2 packages built:

- python313Packages.opentelemetry-instrumentation-system-metrics
- python314Packages.opentelemetry-instrumentation-system-metrics

---
### `aarch64-darwin`

  ✅ 2 packages built:

- python313Packages.opentelemetry-instrumentation-system-metrics
- python314Packages.opentelemetry-instrumentation-system-metrics

---

inventree
<pre>    raise exc_value
  File &quot;/nix/store/c65kinrldwjpw0c8mwkhxgkkkyinxzgk-python3.14-django-5.2.19/lib/python3.14/site-packages/django/core/handlers/exception.py&quot;, line 55, in inner
    response = get_response(request)
  File &quot;/nix/store/c65kinrldwjpw0c8mwkhxgkkkyinxzgk-python3.14-django-5.2.19/lib/python3.14/site-packages/django/core/handlers/base.py&quot;, line 185, in _get_response
    response = middleware_method(
        request, callback, callback_args, callback_kwargs
    )
  File &quot;/build/source/src/backend/InvenTree/InvenTree/middleware.py&quot;, line 267, in process_view
    if self.is_multifactor_logged_in(request):
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/build/source/src/backend/InvenTree/InvenTree/middleware.py&quot;, line 249, in is_multifactor_logged_in
    did_use_passwordless_login(request)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
TypeError: did_use_passwordless_login() missing 1 required positional argument: &#x27;user&#x27;

----------------------------------------------------------------------
Ran 44 tests in 12.414s

FAILED (errors=1)
Destroying test database for alias &#x27;default&#x27;...</pre>

---

inventree
<pre>    raise exc_value
  File &quot;/nix/store/mfsarwf40ijvib4z2nnaz0ng0kznpvwr-python3.14-django-5.2.19/lib/python3.14/site-packages/django/core/handlers/exception.py&quot;, line 55, in inner
    response = get_response(request)
  File &quot;/nix/store/mfsarwf40ijvib4z2nnaz0ng0kznpvwr-python3.14-django-5.2.19/lib/python3.14/site-packages/django/core/handlers/base.py&quot;, line 185, in _get_response
    response = middleware_method(
        request, callback, callback_args, callback_kwargs
    )
  File &quot;/build/source/src/backend/InvenTree/InvenTree/middleware.py&quot;, line 267, in process_view
    if self.is_multifactor_logged_in(request):
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/build/source/src/backend/InvenTree/InvenTree/middleware.py&quot;, line 249, in is_multifactor_logged_in
    did_use_passwordless_login(request)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
TypeError: did_use_passwordless_login() missing 1 required positional argument: &#x27;user&#x27;

----------------------------------------------------------------------
Ran 44 tests in 24.520s

FAILED (errors=1)
Destroying test database for alias &#x27;default&#x27;...</pre>
