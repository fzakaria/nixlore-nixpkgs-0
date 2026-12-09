From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Wed, 09 Dec 2026 14:18:03 +0000
Message-ID: <578423.c7553970706@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423#issuecomment-7553970706
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209141803.tJozIImhuXtF61EahbFtobGe20k3-SEp0Pc4HVs7Ezw@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578423`
Commit: `15f1bf49a282f8148390a3ad96da5f9ff1317f7a`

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

  ✅ 47 packages built:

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

  ✅ 42 packages built:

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
========================= 1 warning, 6 errors in 0.99s =========================</pre>

irrd
<pre>/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/routing.py:697: in app
    await route.handle(scope, receive, send)
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/routing.py:457: in handle
    await self.app(scope, receive, send)
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/routing.py:676: in __call__
    await self.middleware_stack(scope, receive, send)
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/routing.py:697: in app
    await route.handle(scope, receive, send)
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/routing.py:457: in handle
    await self.app(scope, receive, send)
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/routing.py:676: in __call__
    await self.middleware_stack(scope, receive, send)
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/routing.py:697: in app
    await route.handle(scope, receive, send)
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/routing.py:282: in handle
    await self.app(scope, receive, send)
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/routing.py:65: in app
    await wrap_app_handling_exceptions(app, request)(scope, receive, send)
/nix/store/wp8s4i1fi7mzr8z4pkv3cl6llaw0jzdx-python3.14-starlette-1.7.0/lib/python3.14/site-packages/starlette/_exception_handler.py:53: in wrapped_app
    rais</pre>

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
========================= 1 warning, 6 errors in 0.98s =========================</pre>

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
========================= 1 warning, 6 errors in 0.92s =========================</pre>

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
  /nix/var/nix/b/7rdn55f4f4gjnkwbd55qgfp9l6/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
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
========================= 1 warning, 6 errors in 0.51s =========================</pre>

python313Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/7ahsc129839ybn6i92j9j9hvlkqqr8h2-python3.13-rich-15.0.0/lib/python3.13/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=============================== warnings summary ===============================
tests/forms/app/conftest.py:11
  /nix/var/nix/b/461vw7az3a07r05149lm32xgaf/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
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
========================= 1 warning, 6 errors in 0.42s =========================</pre>

python314Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/ww33bjqmgl01j2vb1fygx982ya3sx2mz-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=============================== warnings summary ===============================
tests/forms/app/conftest.py:11
  /nix/var/nix/b/606nslqg64fs7yr2g7qk5i0587/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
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
========================= 1 warning, 6 errors in 0.49s =========================</pre>
