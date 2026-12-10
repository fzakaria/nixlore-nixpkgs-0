From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Thu, 10 Dec 2026 14:26:48 +0000
Message-ID: <578423.c7589207474@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423#issuecomment-7589207474
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578423`
Commit: `fa50b86a721d1533f9c30de67fdd48905607e78a`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.wtforms_3_3
- python314Packages.wtforms_3_3

  ❌ 4 packages failed to build:

- beanhub-cli
- irrd
- python313Packages.beanhub-cli
- python314Packages.beanhub-cli

  ✅ 50 packages built:

- archivy
- calibre-web
- canaille
- changedetection-io
- etesync-dav
- liberaforms
- mediagoblin
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-admin
- python313Packages.flask-ldap3-login
- python313Packages.flask-mongoengine
- python313Packages.flask-security
- python313Packages.flask-wtf
- python313Packages.flask-wtforms-htmx
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.pysfcgal
- python313Packages.starlette-wtf
- python313Packages.vaa
- python313Packages.wtf-peewee
- python313Packages.wtforms
- python313Packages.wtforms-bootstrap5
- python313Packages.wtforms-htmx
- python313Packages.wtforms-htmx-components
- python313Packages.wtforms-sqlalchemy
- python313Packages.wtforms_3_2
- python314Packages.beanhub-forms
- python314Packages.deal
- python314Packages.flask-admin
- python314Packages.flask-ldap3-login
- python314Packages.flask-mongoengine
- python314Packages.flask-security
- python314Packages.flask-wtf
- python314Packages.flask-wtforms-htmx
- python314Packages.icontract
- python314Packages.pylddwrap
- python314Packages.pysfcgal
- python314Packages.starlette-wtf
- python314Packages.vaa
- python314Packages.wtf-peewee
- python314Packages.wtforms
- python314Packages.wtforms-bootstrap5
- python314Packages.wtforms-htmx
- python314Packages.wtforms-htmx-components
- python314Packages.wtforms-sqlalchemy
- python314Packages.wtforms_3_2
- vwsfriend

---
### `aarch64-darwin`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.wtforms_3_3
- python314Packages.wtforms_3_3

  ❌ 3 packages failed to build:

- beanhub-cli
- python313Packages.beanhub-cli
- python314Packages.beanhub-cli

  ✅ 45 packages built:

- archivy
- calibre-web
- changedetection-io
- mediagoblin
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-admin
- python313Packages.flask-ldap3-login
- python313Packages.flask-mongoengine
- python313Packages.flask-security
- python313Packages.flask-wtf
- python313Packages.flask-wtforms-htmx
- python313Packages.icontract
- python313Packages.pysfcgal
- python313Packages.starlette-wtf
- python313Packages.vaa
- python313Packages.wtf-peewee
- python313Packages.wtforms
- python313Packages.wtforms-bootstrap5
- python313Packages.wtforms-htmx
- python313Packages.wtforms-htmx-components
- python313Packages.wtforms-sqlalchemy
- python313Packages.wtforms_3_2
- python314Packages.beanhub-forms
- python314Packages.deal
- python314Packages.flask-admin
- python314Packages.flask-ldap3-login
- python314Packages.flask-mongoengine
- python314Packages.flask-security
- python314Packages.flask-wtf
- python314Packages.flask-wtforms-htmx
- python314Packages.icontract
- python314Packages.pysfcgal
- python314Packages.starlette-wtf
- python314Packages.vaa
- python314Packages.wtf-peewee
- python314Packages.wtforms
- python314Packages.wtforms-bootstrap5
- python314Packages.wtforms-htmx
- python314Packages.wtforms-htmx-components
- python314Packages.wtforms-sqlalchemy
- python314Packages.wtforms_3_2
- vwsfriend

---

Error logs: `x86_64-linux`

beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/jcadkccp4cpwvgh9casg6ssmix63lvfq-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=============================== warnings summary ===============================
tests/forms/app/conftest.py:11
  /build/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/connect/test_dump.py
ERROR tests/connect/test_sync.py
ERROR tests/forms/test_validator.py
ERROR tests/inbox/test_dump.py
ERROR tests/test_format.py
ERROR tests/test_login.py
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 6 errors in 0.84s =========================</pre>

irrd
<pre>    raise exc
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/_exception_handler.py:42: in wrapped_app
    await app(scope, receive, sender)
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/routing.py:62: in app
    response = await f(request)
               ^^^^^^^^^^^^^^^^
irrd/webui/helpers.py:47: in endpoint_wrapper
    permitted = await limiter.test(rate_limit, RATE_LIMIT_POST_200_NAMESPACE, host)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/8iqp787nahhrna80zadz6if3xbr2gqkw-python3.14-limits-5.6.0/lib/python3.14/site-packages/limits/aio/strategies.py:114: in test
    res = await cast(MovingWindowSupport, self.storage).get_moving_window(
/nix/store/8iqp787nahhrna80zadz6if3xbr2gqkw-python3.14-limits-5.6.0/lib/python3.14/site-packages/limits/aio/storage/base.py:28: in inner
    return await fn(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/8iqp787nahhrna80zadz6if3xbr2gqkw-python3.14-limits-5.6.0/lib/python3.14/site-packages/limits/aio/storage/base.py:28: in inner
    return await fn(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/8iqp787nahhrna80zadz6if3xbr2gqkw-python3.14-limits-5.6.0/lib/python3.14/site-packages/limits/aio/storage/redis/__init__.py:202: in get_moving_window
    return await self.bridge.get_moving_window(key, limit, expiry)
   </pre>

python313Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/349kb2pi8jlg5xs5000vw9vv12s4wb29-python3.13-rich-15.0.0/lib/python3.13/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=============================== warnings summary ===============================
tests/forms/app/conftest.py:11
  /build/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/connect/test_dump.py
ERROR tests/connect/test_sync.py
ERROR tests/forms/test_validator.py
ERROR tests/inbox/test_dump.py
ERROR tests/test_format.py
ERROR tests/test_login.py
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 6 errors in 1.18s =========================</pre>

python314Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/jcadkccp4cpwvgh9casg6ssmix63lvfq-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=============================== warnings summary ===============================
tests/forms/app/conftest.py:11
  /build/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/connect/test_dump.py
ERROR tests/connect/test_sync.py
ERROR tests/forms/test_validator.py
ERROR tests/inbox/test_dump.py
ERROR tests/test_format.py
ERROR tests/test_login.py
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 6 errors in 1.13s =========================</pre>

---

Error logs: `aarch64-darwin`

beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/ww33bjqmgl01j2vb1fygx982ya3sx2mz-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=============================== warnings summary ===============================
tests/forms/app/conftest.py:11
  /nix/var/nix/b/3md4nfgpr8mpmqvjrk3pjamfww/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/connect/test_dump.py
ERROR tests/connect/test_sync.py
ERROR tests/forms/test_validator.py
ERROR tests/inbox/test_dump.py
ERROR tests/test_format.py
ERROR tests/test_login.py
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 6 errors in 0.30s =========================</pre>

python313Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/7ahsc129839ybn6i92j9j9hvlkqqr8h2-python3.13-rich-15.0.0/lib/python3.13/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=============================== warnings summary ===============================
tests/forms/app/conftest.py:11
  /nix/var/nix/b/4lqsrgbbgssp8qfy8c7bsvcfdn/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/connect/test_dump.py
ERROR tests/connect/test_sync.py
ERROR tests/forms/test_validator.py
ERROR tests/inbox/test_dump.py
ERROR tests/test_format.py
ERROR tests/test_login.py
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 6 errors in 0.30s =========================</pre>

python314Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/ww33bjqmgl01j2vb1fygx982ya3sx2mz-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=============================== warnings summary ===============================
tests/forms/app/conftest.py:11
  /nix/var/nix/builds/nix-83478-1755380096/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/connect/test_dump.py
ERROR tests/connect/test_sync.py
ERROR tests/forms/test_validator.py
ERROR tests/inbox/test_dump.py
ERROR tests/test_format.py
ERROR tests/test_login.py
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 6 errors in 1.84s =========================</pre>
