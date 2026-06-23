From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] canaille: 0.2.7 -> 0.3.6
Date: Tue, 23 Jun 2026 11:29:16 +0000
Message-ID: <534234.c4778704155@nixpkgs.nixlore.dev>
In-Reply-To: <534234@nixpkgs.nixlore.dev>
References: <534234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534234#issuecomment-4778704155
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534234`
Commit: `62494ca032005fff83a7d64097df8198bfcad13d`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.flask-appbuilder
- python314Packages.flask-appbuilder

  :x: 9 packages failed to build:

- mediagoblin
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.flask-admin
- python313Packages.flask-security
- python313Packages.wtforms-sqlalchemy
- python314Packages.flask-admin
- python314Packages.flask-security
- python314Packages.wtforms-sqlalchemy

  :white_check_mark: 34 packages built:

- beanhub-cli (python313Packages.beanhub-cli)
- calibre-web
- canaille
- changedetection-io
- etesync-dav
- irrd
- python313Packages.beanhub-forms
- python313Packages.deal
- python313Packages.flask-ldap3-login
- python313Packages.flask-mongoengine
- python313Packages.flask-wtf
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.pysfcgal
- python313Packages.starlette-wtf
- python313Packages.vaa
- python313Packages.wtf-peewee
- python313Packages.wtforms
- python313Packages.wtforms-bootstrap5
- python314Packages.beanhub-cli
- python314Packages.beanhub-forms
- python314Packages.deal
- python314Packages.flask-ldap3-login
- python314Packages.flask-mongoengine
- python314Packages.flask-wtf
- python314Packages.icontract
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

python313Packages.flask-admin
<pre>FAILED flask_admin/tests/sqla/test_basic.py::test_custom_form_base[SQLALiteProvider-with_db] - .
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLAProvider-with_session_deprecated] - De.
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLAProvider-with_db] - DeprecationWarning.
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLALiteProvider-with_db] - DeprecationWar.
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLAProvider-with_session_deprecated2
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLAProvider-with_db] - assert 500 =2
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLALiteProvider-with_db] - assert 52
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLAProv2
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLAProv2
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLALite2
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLAProvider-with_session_deprecated] -e
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLAProvider-with_db] - assert False
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLALiteProvider-with_db] - assert False
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLAProvider-with_sessio0
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLAProvider-with_db] - 0
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLALiteProvider-with_db0
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLAProvider-with_session_0
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLAProvider-with_db] - as0
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLALiteProvider-with_db] 0
=========== 59 failed, 298 passed, 81 skipped, 13 xfailed in 42.86s ============</pre>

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
==== 205 failed, 615 passed, 20 skipped, 1 deselected in 139.92s (0:02:19) =====</pre>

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
E               DeprecationWarning: Passing SelectField choices as tuples is deprecated and will be .

/nix/store/9k7ys9klgzac04daml902m8vw1qjam4r-python3.13-wtforms-3.3.0b3/lib/python3.13/site-packages/g
=========================== short test summary info ============================
FAILED tests/test_main.py::ModelFormTest::test_auto_validators - DeprecationWarning: Passing SelectF.
FAILED tests/test_main.py::ModelFormTest::test_convert_basic - DeprecationWarning: Passing SelectFie.
FAILED tests/test_main.py::ModelFormTest::test_no_mro - DeprecationWarning: Passing SelectField choi.
FAILED tests/test_main.py::ModelFormTest2::test_convert_types - DeprecationWarning: Passing SelectFi.
========================= 4 failed, 17 passed in 0.83s =========================</pre>

python314Packages.flask-admin
<pre>FAILED flask_admin/tests/sqla/test_basic.py::test_custom_form_base[SQLALiteProvider-with_db] - .
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLAProvider-with_session_deprecated] - De.
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLAProvider-with_db] - DeprecationWarning.
FAILED flask_admin/tests/sqla/test_basic.py::test_ajax_fk[SQLALiteProvider-with_db] - DeprecationWar.
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLAProvider-with_session_deprecated2
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLAProvider-with_db] - assert 500 =2
FAILED flask_admin/tests/sqla/test_basic.py::test_safe_redirect[SQLALiteProvider-with_db] - assert 52
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLAProv2
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLAProv2
FAILED flask_admin/tests/sqla/test_basic.py::test_relative_redirect_on_save_and_add_another[SQLALite2
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLAProvider-with_session_deprecated] -e
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLAProvider-with_db] - assert False
FAILED flask_admin/tests/sqla/test_basic.py::test_page_title[SQLALiteProvider-with_db] - assert False
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLAProvider-with_sessio0
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLAProvider-with_db] - 0
FAILED flask_admin/tests/sqla/test_form_rules.py::test_rule_inlinefieldlist[SQLALiteProvider-with_db0
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLAProvider-with_session_0
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLAProvider-with_db] - as0
FAILED flask_admin/tests/sqla/test_form_rules.py::test_inline_model_rules[SQLALiteProvider-with_db] 0
=========== 59 failed, 298 passed, 81 skipped, 13 xfailed in 45.60s ============</pre>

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
==== 205 failed, 615 passed, 20 skipped, 1 deselected in 134.09s (0:02:14) =====</pre>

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
E               DeprecationWarning: Passing SelectField choices as tuples is deprecated and will be .

/nix/store/4ihl97abyzphy7qvw8rw38xdn45nln8p-python3.14-wtforms-3.3.0b3/lib/python3.14/site-packages/g
=========================== short test summary info ============================
FAILED tests/test_main.py::ModelFormTest::test_auto_validators - DeprecationWarning: Passing SelectF.
FAILED tests/test_main.py::ModelFormTest::test_convert_basic - DeprecationWarning: Passing SelectFie.
FAILED tests/test_main.py::ModelFormTest::test_no_mro - DeprecationWarning: Passing SelectField choi.
FAILED tests/test_main.py::ModelFormTest2::test_convert_types - DeprecationWarning: Passing SelectFi.
========================= 4 failed, 17 passed in 0.71s =========================</pre>
