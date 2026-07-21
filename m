From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] canaille: 0.2.7 -> 0.3.6
Date: Tue, 21 Jul 2026 09:55:56 +0000
Message-ID: <534234.c5032584642@nixpkgs.nixlore.dev>
In-Reply-To: <534234@nixpkgs.nixlore.dev>
References: <534234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534234#issuecomment-5032584642
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534234`
Commit: `ed059b206af527d84ac5a8f71b14c6496e6c6ac2`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- mediagoblin
- python313Packages.flask-appbuilder
- python314Packages.flask-appbuilder

  :x: 16 packages failed to build:

- beanhub-cli
- etesync-dav
- fittrackee
- irrd
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.beanhub-cli
- python313Packages.flask-admin
- python313Packages.flask-security
- python313Packages.pysfcgal
- python313Packages.wtforms-sqlalchemy
- python314Packages.beanhub-cli
- python314Packages.flask-admin
- python314Packages.flask-security
- python314Packages.pysfcgal
- python314Packages.wtforms-sqlalchemy

  :white_check_mark: 32 packages built:

- calibre-web
- canaille
- changedetection-io
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-dramatiq
- python313Packages.flask-ldap3-login
- python313Packages.flask-mongoengine
- python313Packages.flask-wtf
- python313Packages.icontract
- python313Packages.periodiq
- python313Packages.pylddwrap
- python313Packages.starlette-wtf
- python313Packages.vaa
- python313Packages.wtf-peewee
- python313Packages.wtforms
- python313Packages.wtforms-bootstrap5
- python314Packages.beanhub-forms
- python314Packages.deal
- python314Packages.flask-dramatiq
- python314Packages.flask-ldap3-login
- python314Packages.flask-mongoengine
- python314Packages.flask-wtf
- python314Packages.icontract
- python314Packages.periodiq
- python314Packages.pylddwrap
- python314Packages.starlette-wtf
- python314Packages.vaa
- python314Packages.wtf-peewee
- python314Packages.wtforms
- python314Packages.wtforms-bootstrap5
- vwsfriend

---

Error logs: `x86_64-linux`

beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/vq89awyxcv789k30wxwsdc8cgg1qq61s-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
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
========================= 1 warning, 6 errors in 0.77s =========================</pre>

fittrackee
<pre>==================================== ERRORS ====================================
______ ERROR collecting fittrackee/tests/workouts/test_workouts_model.py _______
fittrackee/tests/workouts/test_workouts_model.py::TestWorkoutModelForOwner::test_it_returns_equipments: in &quot;parametrize&quot; the number of names (1):
  [&#x27;input_args&#x27;]
must be equal to the number of values (2):
  {&#x27;light&#x27;: False, &#x27;with_equipments&#x27;: True}
=========================== short test summary info ============================
ERROR fittrackee/tests/workouts/test_workouts_model.py::TestWorkoutModelForOwner - Failed: fittrackee/tests/workouts/test_workouts_model.py::TestWorkoutModelF...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 7.63s ===============================
stopping postgresql
waiting for server to shut down....2026-07-21 09:45:09.595 UTC [1778] LOG:  received fast shutdown request
2026-07-21 09:45:09.595 UTC [1778] LOG:  aborting any active transactions
2026-07-21 09:45:09.597 UTC [1778] LOG:  background worker &quot;logical replication launcher&quot; (PID 1787) exited with exit code 1
2026-07-21 09:45:09.597 UTC [1782] LOG:  shutting down
2026-07-21 09:45:09.597 UTC [1782] LOG:  checkpoint starting: shutdown immediate
2026-07-21 09:45:09.620 UTC [1782] LOG:  checkpoint complete: wrote 1979 buffers (12.1%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 1 recycled; write=0.023 s, sync=0.001 s, total=0.024 s; sync files=328, longest=0.001 s, average=0.001 s; distance=14076 kB, estimate=14076 kB; lsn=0/2522F50, redo lsn=0/2522F50
2026-07-21 09:45:09.633 UTC [1778] LOG:  database system is shut down
 done
server stopped</pre>

python313Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/3w4bfb9s5jby1yris0b6xgpj63f8m56d-python3.13-rich-15.0.0/lib/python3.13/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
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
========================= 1 warning, 6 errors in 0.83s =========================</pre>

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
=========== 59 failed, 298 passed, 81 skipped, 13 xfailed in 52.41s ============</pre>

python313Packages.flask-security
<pre>SKIPPED [1] tests/test_datastore.py:150: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:187: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:202: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:213: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:221: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:229: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:250: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:271: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:317: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:348: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:360: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:428: This test only works on postgres
SKIPPED [1] tests/test_datastore.py:490: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:524: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:576: pony requires python3.12 or lower
SKIPPED [1] tests/test_hashing.py:188: unconditional skip
SKIPPED [1] tests/test_hashing.py:203: unconditional skip
SKIPPED [1] tests/test_misc.py:852: unconditional skip
SKIPPED [1] tests/test_misc.py:1547: unconditional skip
==== 205 failed, 615 passed, 20 skipped, 1 deselected in 158.25s (0:02:38) =====</pre>

python313Packages.wtforms-sqlalchemy
<pre>        for item in items:
            if isinstance(item, (SelectChoice, Choice)):
                continue
            if isinstance(item, tuple):
&gt;               warnings.warn(
                    &quot;Passing SelectField choices as tuples is deprecated and &quot;
                    &quot;will be removed in wtforms 3.4. Please use SelectChoice &quot;
                    &quot;instead.&quot;,
                    DeprecationWarning,
                    stacklevel=3,
                )
E               DeprecationWarning: Passing SelectField choices as tuples is deprecated and will be removed in wtforms 3.4. Please use SelectChoice instead.

/nix/store/skf291v8blqizb4ys7qf9854w1dk1gjy-python3.13-wtforms-3.3.0b3/lib/python3.13/site-packages/wtforms/fields/choices.py:325: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/test_main.py::ModelFormTest::test_auto_validators - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_convert_basic - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_no_mro - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest2::test_convert_types - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
========================= 4 failed, 17 passed in 0.71s =========================</pre>

python314Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/vq89awyxcv789k30wxwsdc8cgg1qq61s-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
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
========================= 1 warning, 6 errors in 0.82s =========================</pre>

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
=========== 59 failed, 298 passed, 81 skipped, 13 xfailed in 53.67s ============</pre>

python314Packages.flask-security
<pre>SKIPPED [1] tests/test_datastore.py:150: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:187: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:202: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:213: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:221: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:229: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:250: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:271: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:317: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:348: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:360: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:428: This test only works on postgres
SKIPPED [1] tests/test_datastore.py:490: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:524: pony requires python3.12 or lower
SKIPPED [1] tests/test_datastore.py:576: pony requires python3.12 or lower
SKIPPED [1] tests/test_hashing.py:188: unconditional skip
SKIPPED [1] tests/test_hashing.py:203: unconditional skip
SKIPPED [1] tests/test_misc.py:852: unconditional skip
SKIPPED [1] tests/test_misc.py:1547: unconditional skip
= 204 failed, 615 passed, 20 skipped, 1 deselected, 1 error in 156.60s (0:02:36) =</pre>

python314Packages.wtforms-sqlalchemy
<pre>        for item in items:
            if isinstance(item, (SelectChoice, Choice)):
                continue
            if isinstance(item, tuple):
&gt;               warnings.warn(
                    &quot;Passing SelectField choices as tuples is deprecated and &quot;
                    &quot;will be removed in wtforms 3.4. Please use SelectChoice &quot;
                    &quot;instead.&quot;,
                    DeprecationWarning,
                    stacklevel=3,
                )
E               DeprecationWarning: Passing SelectField choices as tuples is deprecated and will be removed in wtforms 3.4. Please use SelectChoice instead.

/nix/store/4v5xkgamznh0xwf8l87c3vjl6q1skwq4-python3.14-wtforms-3.3.0b3/lib/python3.14/site-packages/wtforms/fields/choices.py:325: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/test_main.py::ModelFormTest::test_auto_validators - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_convert_basic - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_no_mro - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest2::test_convert_types - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
========================= 4 failed, 17 passed in 0.69s =========================</pre>
