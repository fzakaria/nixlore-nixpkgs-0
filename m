From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-instrumentation-system-metrics: disable broken tests
Date: Fri, 13 Nov 2026 00:41:24 +0000
Message-ID: <587444.c6840267981@nixpkgs.nixlore.dev>
In-Reply-To: <587444@nixpkgs.nixlore.dev>
References: <587444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587444#issuecomment-6840267981
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587444`
Commit: `a0e15db4ac022a001986413440ce58ec8bac8530`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- inventree

  ✅ 2 packages built:

- python314Packages.opentelemetry-instrumentation-system-metrics
- python313Packages.opentelemetry-instrumentation-system-metrics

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
Ran 44 tests in 19.352s

FAILED (errors=1)
Destroying test database for alias &#x27;default&#x27;...</pre>
