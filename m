From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] canaille: 0.2.7 -> 0.3.6
Date: Wed, 15 Jul 2026 13:06:48 +0000
Message-ID: <534234.c4980910709@nixpkgs.nixlore.dev>
In-Reply-To: <534234@nixpkgs.nixlore.dev>
References: <534234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534234#issuecomment-4980910709
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534234`
Commit: `01fa4c40fce22192fbb121c32def8bd9215d4c79`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.flask-appbuilder
- python314Packages.flask-appbuilder

  :x: 14 packages failed to build:

- beanhub-cli (python314Packages.beanhub-cli)
- calibre-web
- fittrackee
- irrd
- mediagoblin
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.beanhub-cli
- python313Packages.flask-admin
- python313Packages.flask-security
- python313Packages.wtforms-sqlalchemy
- python314Packages.flask-admin
- python314Packages.flask-security
- python314Packages.wtforms-sqlalchemy

  :white_check_mark: 34 packages built:

- canaille
- changedetection-io
- etesync-dav
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-dramatiq
- python313Packages.flask-ldap3-login
- python313Packages.flask-mongoengine
- python313Packages.flask-wtf
- python313Packages.icontract
- python313Packages.periodiq
- python313Packages.pylddwrap
- python313Packages.pysfcgal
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
- python314Packages.pysfcgal
- python314Packages.starlette-wtf
- python314Packages.vaa
- python314Packages.wtf-peewee
- python314Packages.wtforms
- python314Packages.wtforms-bootstrap5
- vwsfriend

---

Error logs: `x86_64-linux`

beanhub-cli
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_login.py:14: in &lt;module&gt;
    from beanhub_cli.main import cli
beanhub_cli/main.py:1: in &lt;module&gt;
    from . import format  # noqa
    ^^^^^^^^^^^^^^^^^^^^
beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/ijldmpn8mcrihv6ff39kpvb3nk176n56-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=========================== short test summary info ============================
ERROR tests/connect/test_dump.py
ERROR tests/connect/test_sync.py
ERROR tests/forms/test_validator.py
ERROR tests/inbox/test_dump.py
ERROR tests/test_format.py
ERROR tests/test_login.py
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 6 errors in 1.07s ===============================</pre>

fittrackee
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fittrackee-0.11.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/fittrackee-0.11.2...OK
Repacking wheel as ./fittrackee-0.11.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fittrackee-0.11.2-py3-none-any.whl
  - dramatiq&lt;2.0.0,&gt;=1.15.0 not satisfied by version 2.1.0
  - staticmap3&lt;0.2.0,&gt;=0.1.0 not satisfied by version 0.2.0</pre>

python313Packages.beanhub-cli
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_login.py:14: in &lt;module&gt;
    from beanhub_cli.main import cli
beanhub_cli/main.py:1: in &lt;module&gt;
    from . import format  # noqa
    ^^^^^^^^^^^^^^^^^^^^
beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/6msvpplcpf5qpsfygrn6d9izp0jdym9b-python3.13-rich-15.0.0/lib/python3.13/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
=========================== short test summary info ============================
ERROR tests/connect/test_dump.py
ERROR tests/connect/test_sync.py
ERROR tests/forms/test_validator.py
ERROR tests/inbox/test_dump.py
ERROR tests/test_format.py
ERROR tests/test_login.py
!!!!!!!!!!!!!!!!!!! Interrupted: 6 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 6 errors in 0.89s ===============================</pre>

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
=========== 59 failed, 298 passed, 81 skipped, 13 xfailed in 50.27s ============</pre>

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
==== 205 failed, 615 passed, 20 skipped, 1 deselected in 151.50s (0:02:31) =====</pre>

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

/nix/store/rq28grwrq8zqzy92k9iimdwwl1pknpk1-python3.13-wtforms-3.3.0b3/lib/python3.13/site-packages/wtforms/fields/choices.py:325: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/test_main.py::ModelFormTest::test_auto_validators - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_convert_basic - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_no_mro - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest2::test_convert_types - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
========================= 4 failed, 17 passed in 0.66s =========================</pre>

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
=========== 59 failed, 298 passed, 81 skipped, 13 xfailed in 46.25s ============</pre>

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
= 204 failed, 615 passed, 20 skipped, 1 deselected, 1 error in 153.93s (0:02:33) =</pre>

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

/nix/store/f6hylhw5z7byb9cygdk4sgyxa4b3vpgz-python3.14-wtforms-3.3.0b3/lib/python3.14/site-packages/wtforms/fields/choices.py:325: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/test_main.py::ModelFormTest::test_auto_validators - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_convert_basic - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_no_mro - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest2::test_convert_types - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
========================= 4 failed, 17 passed in 0.69s =========================</pre>
