From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Wed, 09 Dec 2026 09:33:20 +0000
Message-ID: <578423.c7546646470@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423#issuecomment-7546646470
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209093320.o_TGsJcvtD52mSJ98Mjybz-WofWqcxQC1tAs7SJUIMA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578423`
Commit: `01941ded79f96543da1276d62b6a801d15582591`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.wtforms_3_3
- python314Packages.wtforms_3_3

  ❌ 7 packages failed to build:

- beanhub-cli
- canaille
- irrd
- python313Packages.beanhub-cli
- python313Packages.flask-admin
- python314Packages.beanhub-cli
- python314Packages.flask-admin

  ✅ 46 packages built:

- calibre-web
- changedetection-io
- etesync-dav
- liberaforms
- mediagoblin
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.beanhub-forms
- python313Packages.deal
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

  ❌ 5 packages failed to build:

- beanhub-cli
- python313Packages.beanhub-cli
- python313Packages.flask-admin
- python314Packages.beanhub-cli
- python314Packages.flask-admin

  ✅ 42 packages built:

- calibre-web
- changedetection-io
- mediagoblin
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.beanhub-forms
- python313Packages.deal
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
========================= 1 warning, 6 errors in 1.28s =========================</pre>

canaille
<pre>FAILED tests/core/test_profile_edition.py::test_formcontrol[memory] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 200)
FAILED tests/core/test_profile_edition.py::test_formcontrol[sql:postgresql] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 200)
FAILED tests/core/test_profile_edition.py::test_formcontrol[sql:sqlite] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_add[ldap] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_add[memory] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_add[sql:postgresql] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_add[sql:sqlite] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_delete[ldap] - AssertionError: assert not &lt;canaille.backends.ldap.ldapobjectquery.LDAPObje...
FAILED tests/oidc/test_forms.py::test_fieldlist_delete[memory] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_delete[sql:postgresql] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_delete[sql:sqlite] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_duplicate_value[ldap] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_duplicate_value[memory] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_duplicate_value[sql:postgresql] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_duplicate_value[sql:sqlite] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_empty_value[ldap] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_empty_value[memory] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_empty_value[sql:postgresql] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
FAILED tests/oidc/test_forms.py::test_fieldlist_empty_value[sql:sqlite] - webtest.app.AppError: Bad response: 302 FOUND (not 200)
= 68 failed, 5585 passed, 161 skipped, 2 xfailed, 1 xpassed, 20 warnings in 530.47s (0:08:50) =</pre>

irrd
<pre>FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateInitiate::test_mntner_does_not_exist - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_mfa_requirement - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_render_form - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_valid_submit - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_password - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_token_or_unknown_id - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_missing_confirm - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestSecurityHeaders::test_cookie_uses_host_prefix_and_security_attributes - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
FAILED irrd/webui/tests/test_security_headers.py::TestCacheControlNoStore::test_session_bearing_response_is_no_store - TypeError: BaseConnection.__init__() got an unexpected keyword argument &#x27;pr...
========== 130 failed, 659 passed, 146 warnings in 196.30s (0:03:16) ===========
stopping postgresql
waiting for server to shut down....2026-12-09 09:09:00.556 UTC [1244] LOG:  received fast shutdown request
2026-12-09 09:09:00.561 UTC [1244] LOG:  aborting any active transactions
2026-12-09 09:09:00.564 UTC [1244] LOG:  background worker &quot;logical replication launcher&quot; (PID 1253) exited with exit code 1
2026-12-09 09:09:00.566 UTC [1248] LOG:  shutting down
2026-12-09 09:09:00.569 UTC [1248] LOG:  checkpoint starting: shutdown immediate
.....2026-12-09 09:09:05.970 UTC [1248] LOG:  checkpoint complete: wrote 327 buffers (2.0%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.017 s, sync=4.837 s, total=5.405 s; sync files=23249, longest=0.038 s, average=0.001 s; distance=23115 kB, estimate=23115 kB; lsn=0/32638B0, redo lsn=0/32638B0
2026-12-09 09:09:05.988 UTC [1244] LOG:  database system is shut down
 done
server stopped</pre>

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
========================= 1 warning, 6 errors in 0.91s =========================</pre>

python313Packages.flask-admin
<pre>FAILED flask_admin/tests/sqla/test_basic.py::test_custom_form_base[SQLALiteProvider-with_db] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLAProvider-with_session_deprecated] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLAProvider-with_db] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLALiteProvider-with_db] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLAProvider-with_session_deprecated] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLAProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLALiteProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLAProvider-with_session_deprecated] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLAProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLALiteProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLAProvider-with_session_deprecated] - assert False
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLAProvider-with_db] - assert False
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLALiteProvider-with_db] - assert False
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLAProvider-with_session_deprecated] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLAProvider-with_db] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLALiteProvider-with_db] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLAProvider-with_session_deprecated] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLAProvider-with_db] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLALiteProvider-with_db] - assert 500 == 200
=========== 59 failed, 313 passed, 82 skipped, 13 xfailed in 56.77s ============</pre>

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
========================= 1 warning, 6 errors in 1.40s =========================</pre>

python314Packages.flask-admin
<pre>FAILED flask_admin/tests/sqla/test_basic.py::test_custom_form_base[SQLALiteProvider-with_db] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLAProvider-with_session_deprecated] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLAProvider-with_db] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLALiteProvider-with_db] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLAProvider-with_session_deprecated] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLAProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLALiteProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLAProvider-with_session_deprecated] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLAProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLALiteProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLAProvider-with_session_deprecated] - assert False
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLAProvider-with_db] - assert False
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLALiteProvider-with_db] - assert False
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLAProvider-with_session_deprecated] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLAProvider-with_db] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLALiteProvider-with_db] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLAProvider-with_session_deprecated] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLAProvider-with_db] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLALiteProvider-with_db] - assert 500 == 200
====== 59 failed, 313 passed, 82 skipped, 13 xfailed in 70.55s (0:01:10) =======</pre>

---

Error logs: `aarch64-darwin`

beanhub-cli
<pre>    from . import format  # noqa
    ^^^^^^^^^^^^^^^^^^^^
beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/ww33bjqmgl01j2vb1fygx982ya3sx2mz-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
_____________________ ERROR collecting tests/test_login.py _____________________
ImportError while importing test module &#x27;/nix/var/nix/b/2lkpc9azgm7xd6dnr73nrgy5c8/source/tests/test_login.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/8300vahrrhky5gal8kxgxgaqjc1rwwpv-python3-3.14.10/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_login.py:14: in &lt;module&gt;
    from beanhub_cli.main import cli
beanhub_cli/main.py:1: in &lt;module&gt;
    from . import format  # noqa
    ^^^^^^^^^^^^^^^^^^^^
beanhub_cli/format.py:17: in &lt;m</pre>

python313Packages.beanhub-cli
<pre>tests/forms/test_validator.py:13: in &lt;module&gt;
    from beanhub_cli.main import cli
beanhub_cli/main.py:1: in &lt;module&gt;
    from . import format  # noqa
    ^^^^^^^^^^^^^^^^^^^^
beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/7ahsc129839ybn6i92j9j9hvlkqqr8h2-python3.13-rich-15.0.0/lib/python3.13/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
__________________ ERROR collecting tests/inbox/test_dump.py ___________________
ImportError while importing test module &#x27;/nix/var/nix/b/7d88ls8v3qmzw0dsz339j9zasz/source/tests/inbox/test_dump.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x99c954xqhv71l56f8rj3ygqwsxnsyl0-python3-3.13.18/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/inbox/test_dump.py:20: in &lt;module&gt;
    from beanhub_cli.inbox.main import compute_missing_emails
beanhub</pre>

python313Packages.flask-admin
<pre>    ~~~~~~~~~~~~~~~~^
        formdata=formdata,  # type: ignore[arg-type]
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        **kwargs,
        ^^^^^^^^^
    )
    ^
  File &quot;/nix/store/fl5krccbm5q9z8r28q2q4hmn5dw1m4i5-python3.13-wtforms-3.3.2/lib/python3.13/site-packages/wtforms/form.py&quot;, line 316, in __init__
    super().__init__(
    ~~~~~~~~~~~~~~~~^
        self._unbound_fields,
        ^^^^^^^^^^^^^^^^^^^^^
        meta=meta_obj,
        ^^^^^^^^^^^^^^
        prefix=prefix,
        ^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/fl5krcc</pre>

python314Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/ww33bjqmgl01j2vb1fygx982ya3sx2mz-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=============================== warnings summary ===============================
tests/forms/app/conftest.py:11
  /nix/var/nix/b/554awj333qybmpb4kmjs8lkbwv/source/tests/forms/app/conftest.py:11: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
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

python314Packages.flask-admin
<pre>FAILED flask_admin/tests/sqla/test_basic.py::test_custom_form_base[SQLALiteProvider-with_db] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLAProvider-with_session_deprecated] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLAProvider-with_db] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLALiteProvider-with_db] - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLAProvider-with_session_deprecated] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLAProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLALiteProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLAProvider-with_session_deprecated] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLAProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLALiteProvider-with_db] - assert 500 == 302
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLAProvider-with_session_deprecated] - assert False
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLAProvider-with_db] - assert False
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLALiteProvider-with_db] - assert False
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLAProvider-with_session_deprecated] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLAProvider-with_db] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLALiteProvider-with_db] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLAProvider-with_session_deprecated] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLAProvider-with_db] - assert 500 == 200
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLALiteProvider-with_db] - assert 500 == 200
=========== 59 failed, 313 passed, 82 skipped, 13 xfailed in 15.69s ============</pre>
