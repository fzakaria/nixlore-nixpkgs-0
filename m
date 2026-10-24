From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Sat, 24 Oct 2026 19:22:54 +0000
Message-ID: <578423.c6388495839@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423#issuecomment-6388495839
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024192254.mDLs0RLjXGlykyJGg6Kj78W8AvEqd9B6qEP8qjcQVBo@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578423 --tests`
Commit: `c2d3fff56bb38ae4760c89b18bb7b111f0851f10`

---
### `aarch64-linux`

  ⏩ 2 packages marked as broken and skipped:

- python313Packages.flask-appbuilder
- python314Packages.flask-appbuilder

  ❌ 21 packages failed to build:

- python313Packages.wtforms-sqlalchemy
- etesync-dav
- python314Packages.flask-security
- python313Packages.flask-security
- python313Packages.flask-admin
- python314Packages.wtforms-sqlalchemy
- python314Packages.pysfcgal
- python314Packages.flask-admin
- python314Packages.beanhub-cli
- beanhub-cli
- python313Packages.pysfcgal
- etesync-dav.tests.etesync-dav
- irrd
- canaille
- pgadmin4-desktopmode
- pgadmin4
- python313Packages.beanhub-cli
- mediagoblin
- canaille.tests.canaille
- calibre-web.tests.calibre-web
- pgadmin4.tests.pgadmin4 (pgadmin4-desktopmode.tests.pgadmin4)

  ✅ 27 packages built:

- python313Packages.wtforms
- python313Packages.wtf-peewee
- python313Packages.wtforms-bootstrap5
- python313Packages.flask-wtf
- python314Packages.beanhub-forms
- python313Packages.beanhub-forms
- python313Packages.flask-ldap3-login
- python313Packages.starlette-wtf
- python314Packages.flask-ldap3-login
- python314Packages.flask-wtf
- python313Packages.flask-mongoengine
- python314Packages.flask-mongoengine
- python314Packages.deal
- python314Packages.vaa
- python314Packages.wtforms
- python314Packages.wtf-peewee
- python314Packages.wtforms-bootstrap5
- python314Packages.icontract
- python314Packages.pylddwrap
- python314Packages.starlette-wtf
- python313Packages.vaa
- python313Packages.deal
- python313Packages.icontract
- python313Packages.pylddwrap
- vwsfriend
- calibre-web
- changedetection-io

---

Error logs: `aarch64-linux`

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

/nix/store/36jgpllbz0dgkm4h5rcgyswl28fxvcsj-python3.13-wtforms-3.3.1/lib/python3.13/site-packages/wtforms/fields/choices.py:357: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/test_main.py::ModelFormTest::test_auto_validators - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_convert_basic - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_no_mro - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest2::test_convert_types - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
========================= 4 failed, 17 passed in 7.62s =========================</pre>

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
==== 207 failed, 618 passed, 20 skipped, 1 deselected in 236.82s (0:03:56) =====</pre>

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
= 206 failed, 618 passed, 20 skipped, 1 deselected, 1 error in 214.87s (0:03:34) =</pre>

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
====== 59 failed, 298 passed, 81 skipped, 13 xfailed in 60.89s (0:01:00) =======</pre>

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

/nix/store/vqn8798fnshi5ha1ggskp3r9d5fx1xlj-python3.14-wtforms-3.3.1/lib/python3.14/site-packages/wtforms/fields/choices.py:357: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/test_main.py::ModelFormTest::test_auto_validators - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_convert_basic - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest::test_no_mro - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
FAILED tests/test_main.py::ModelFormTest2::test_convert_types - DeprecationWarning: Passing SelectField choices as tuples is deprecated and...
========================= 4 failed, 17 passed in 7.41s =========================</pre>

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
====== 59 failed, 298 passed, 81 skipped, 13 xfailed in 67.88s (0:01:07) =======</pre>

python314Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/vmnrri18axdfyfv9ih4k4rzml9mq0jdj-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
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

beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/vmnrri18axdfyfv9ih4k4rzml9mq0jdj-python3.14-rich-15.0.0/lib/python3.14/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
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
========================= 1 warning, 6 errors in 1.45s =========================</pre>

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
========== 130 failed, 659 passed, 146 warnings in 151.25s (0:02:31) ===========
stopping postgresql
waiting for server to shut down....2026-10-24 18:40:49.558 UTC [1245] LOG:  received fast shutdown request
2026-10-24 18:40:49.558 UTC [1245] LOG:  aborting any active transactions
2026-10-24 18:40:49.561 UTC [1245] LOG:  background worker &quot;logical replication launcher&quot; (PID 1254) exited with exit code 1
2026-10-24 18:40:49.561 UTC [1249] LOG:  shutting down
2026-10-24 18:40:49.562 UTC [1249] LOG:  checkpoint starting: shutdown immediate
2026-10-24 18:40:50.343 UTC [1249] LOG:  checkpoint complete: wrote 315 buffers (1.9%), wrote 6 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.009 s, sync=0.105 s, total=0.782 s; sync files=23249, longest=0.001 s, average=0.001 s; distance=23217 kB, estimate=23217 kB; lsn=0/3257AE0, redo lsn=0/3257AE0
2026-10-24 18:40:50.360 UTC [1245] LOG:  database system is shut down
 done
server stopped</pre>

canaille
<pre>FAILED tests/oidc/test_dynamic_client_registration_management.py::test_update[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_update[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_update[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_delete[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 204)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_with_inactive_key[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 200)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[memory] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[sql:postgresql] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_dynamic_client_registration_management.py::test_management_token_of_another_client[sql:sqlite] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 403)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[ldap] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[memory] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[sql:postgresql] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
FAILED tests/oidc/test_request_object.py::test_request_object_uri_query[sql:sqlite] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 302)
==== 32 failed, 3866 passed, 85 skipped, 3308 warnings in 293.32s (0:04:53) ====</pre>

python313Packages.beanhub-cli
<pre>beanhub_cli/format.py:17: in &lt;module&gt;
    from .cli import cli
beanhub_cli/cli.py:5: in &lt;module&gt;
    from rich.logging import Console
E   ImportError: cannot import name &#x27;Console&#x27; from &#x27;rich.logging&#x27; (/nix/store/frz2mc9kyhk5ilbm168939mplc0m4vy3-python3.13-rich-15.0.0/lib/python3.13/site-packages/rich/logging.py). Did you mean: &#x27;console&#x27;?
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
========================= 1 warning, 6 errors in 1.41s =========================</pre>
