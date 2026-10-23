From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-ldap: fix build failure `aarch64-darwin`; python3Packages.ldappool: fix build on aarch64-darwin
Date: Fri, 23 Oct 2026 05:41:14 +0000
Message-ID: <577659.c6358287639@nixpkgs.nixlore.dev>
In-Reply-To: <577659@nixpkgs.nixlore.dev>
References: <577659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577659#issuecomment-6358287639
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577659`
Commit: `77288eca45b72d214f5e58f6e8a9295749a50b44`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- oncall
- odoo19

  ❌ 2 packages failed to build:

- canaille
- mealie

  ✅ 25 packages built:

- conpass
- ldapmonitor
- autofs5
- adenum
- python313Packages.dogtag-pki
- python313Packages.flask-simpleldap
- python313Packages.ldappool
- python313Packages.python-ldap
- mediagoblin
- python313Packages.django-auth-ldap
- python314Packages.dogtag-pki
- python314Packages.flask-simpleldap
- python314Packages.ldappool
- python314Packages.python-ldap
- python314Packages.django-auth-ldap
- silenthound
- sssd
- python313Packages.sss
- python314Packages.sss
- calibre-web
- powerdns-admin
- tandoor-recipes
- freeipa
- weblate
- odoo18

---
### `aarch64-linux`

  ⏩ 2 packages marked as broken and skipped:

- oncall
- odoo19

  ❌ 2 packages failed to build:

- canaille
- mealie

  ✅ 25 packages built:

- conpass
- ldapmonitor
- autofs5
- calibre-web
- adenum
- mediagoblin
- python314Packages.django-auth-ldap
- python314Packages.flask-simpleldap
- python314Packages.ldappool
- python314Packages.python-ldap
- python314Packages.sss
- silenthound
- sssd
- python314Packages.dogtag-pki
- python313Packages.python-ldap
- python313Packages.flask-simpleldap
- python313Packages.ldappool
- python313Packages.dogtag-pki
- powerdns-admin
- python313Packages.sss
- python313Packages.django-auth-ldap
- freeipa
- tandoor-recipes
- odoo18
- weblate

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- oncall

  ❌ 3 packages failed to build:

- python314Packages.ldappool
- mediagoblin
- mealie

  ✅ 16 packages built:

- python314Packages.dogtag-pki
- python314Packages.django-auth-ldap
- python314Packages.python-ldap
- silenthound
- python314Packages.flask-simpleldap
- conpass
- ldapmonitor
- python313Packages.python-ldap
- python313Packages.dogtag-pki
- python313Packages.ldappool
- python313Packages.flask-simpleldap
- adenum
- calibre-web
- powerdns-admin
- tandoor-recipes
- python313Packages.django-auth-ldap

---

canaille
<pre>    )
    ^
  File &quot;/nix/store/23jrdfy3g81m1yrzjfjhfc3ahh3n8y9v-python3.14-python-ldap-3.4.8/lib/python3.14/site-packages/ldap/ldapobject.py&quot;, line 553, in result4
    ldap_result = self._ldap_call(self._l.result4,msgid,all,timeout,add_ctrls,add_intermediates,add_extop)
  File &quot;/nix/store/23jrdfy3g81m1yrzjfjhfc3ahh3n8y9v-python3.14-python-ldap-3.4.8/lib/python3.14/site-packages/ldap/ldapobject.py&quot;, line 128, in _ldap_call
    result = func(*args,**kwargs)
ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Already exists&#x27;, &#x27;ctrls&#x27;: []}
=============================== warnings summary ===============================
tests/scim/test_client.py: 1344 warnings
tests/scim/test_errors.py: 40 warnings
tests/scim/test_patch.py: 208 warnings
tests/scim/test_scim_tester.py: 1716 warnings
  /nix/store/cr4bjqmaj4nhyj051wv1g0mknf07ajmf-python3.14-scim2-client-0.7.5/lib/python3.14/site-packages/scim2_client/client.py:329: DeprecationWarning: Resource.get_by_payload is deprecated, use scim2_models.get_model_by_payload instead. Will be removed in 0.8.0.
    actual_type = Resource.get_by_payload(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/oidc/test_authorization_code_flow.py::test_nominal_case_get[ldap] - webtest.app.AppError: Bad response: 500 INTERNAL SERVER ERROR (not 302)
ERROR tests/oidc/test_client_admin.py::test_jwks_is_not_json[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
= 1 failed, 3896 passed, 85 skipped, 3308 warnings, 1 error in 562.71s (0:09:22) =</pre>

---

canaille
<pre>ERROR tests/scim/test_etag.py::test_put_user_with_matching_etag[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_etag.py::test_put_user_with_wildcard_if_match[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_etag.py::test_put_user_with_mismatched_etag[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_client.py::test_user_from_canaille_to_scim_client_without_enterprise_user_extension[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 4, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_me.py::test_get_me_returns_etag[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_user_replace_simple_attribute[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_group_replace_members[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_user_activate_deactivate[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_group_add_invalid_member[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_replace_user_password[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_group_add_member[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_delete_user_password[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_invalid_operation[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_user_add_email[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_user_no_modifications[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_user_remove_attribute[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_group_no_modification[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_patch.py::test_patch_user_multiple_operations[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
ERROR tests/scim/test_permissions.py::test_user_token_without_manage_users_cannot_list_users[ldap] - ldap.ALREADY_EXISTS: {&#x27;msgtype&#x27;: 105, &#x27;msgid&#x27;: 2, &#x27;result&#x27;: 68, &#x27;desc&#x27;: &#x27;Al...
= 6 failed, 3764 passed, 85 skipped, 3174 warnings, 128 errors in 314.08s (0:05:14) =</pre>

---

python314Packages.ldappool
<pre>  File &quot;/nix/var/nix/builds/nix-1559-1271145238/ldappool-3.0.0/ldappool/__init__.py&quot;, line 230, in _bind
    conn.simple_bind_s(bind, passwd)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File &quot;/nix/var/nix/builds/nix-1559-1271145238/ldappool-3.0.0/ldappool/tests/test_ldapconnection.py&quot;, line 81, in _bind_fails_timeout_failover
    raise ldap.TIMEOUT(&#x27;LDAP connection timeout&#x27;)
ldap.TIMEOUT: LDAP connection timeout
.....F.
======================================================================
FAIL: test_pool_full (ldappool.tests.test_ldappool.TestLDAPSQLAuth.test_pool_full)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-1559-1271145238/ldappool-3.0.0/ldappool/tests/test_ldappool.py&quot;, line 203, in test_pool_full
    self.assertEqual(len(pool), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 13 tests in 6.151s

FAILED (failures=1)</pre>

mediagoblin
<pre>mediagoblin/tests/test_notifications.py::TestNotifications::test_comment_notification[False]
mediagoblin/tests/test_notifications.py::TestNotifications::test_mark_all_comment_notifications_seen
mediagoblin/tests/test_tags.py::test_list_of_dicts_conversion
  /nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/lib/python3.14/multiprocessing/popen_fork.py:76: DeprecationWarning: This process (pid=51309) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

mediagoblin/tests/test_auth.py::test_register_views
mediagoblin/tests/test_auth.py::test_authentication_views
mediagoblin/tests/test_oauth1.py::TestOAuth::test_client_client_register_limited_info
mediagoblin/tests/test_oauth1.py::TestOAuth::test_client_register_full_info
mediagoblin/tests/test_submission.py::TestSubmissionAudio::test_audio
mediagoblin/tests/test_timesince.py::test_timesince
  /nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/lib/python3.14/multiprocessing/popen_fork.py:76: DeprecationWarning: This process (pid=51307) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED mediagoblin/tests/test_openid.py::TestOpenIDPlugin::test_bad_login - /nix/var/nix/builds/nix-44098-1483257802/source/mediagoblin/tests/test_open...
FAILED mediagoblin/tests/test_submission.py::TestSubmissionAudioVideo::test_audio_and_video - self = &lt;mediagoblin.tests.test_submission.TestSubmissionAudioVideo object a...
=========== 2 failed, 186 passed, 205 warnings in 208.06s (0:03:28) ============</pre>
