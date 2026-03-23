From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.python-ldap: fix build
Date: Mon, 23 Mar 2026 04:24:43 +0000
Message-ID: <501919.c4107889762@nixpkgs.nixlore.dev>
In-Reply-To: <501919@nixpkgs.nixlore.dev>
References: <501919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501919#issuecomment-4107889762
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501919`
Commit: [`2df10041fce3d9de6141adbfd997c80ffbe8c7e9`](https://github.com/NixOS/nixpkgs/commit/2df10041fce3d9de6141adbfd997c80ffbe8c7e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2df10041fce3d9de6141adbfd997c80ffbe8c7e9..pull/501919/head))
Merge: [`93bdd6d12f3039713948cc20756475e454b760b8`](https://github.com/NixOS/nixpkgs/commit/93bdd6d12f3039713948cc20756475e454b760b8)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/23419960919

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- oncall
- oncall.dist

  :x: 3 packages failed to build:

- calibre-web
- calibre-web.dist
- freeipa

  :white_check_mark: 47 packages built:

- adenum
- autofs5
- canaille
- canaille.dist
- conpass
- conpass.dist
- ldapmonitor
- mealie
- mealie.dist
- mediagoblin
- mediagoblin.dist
- odoo18
- odoo18.dist
- odoo19
- odoo19.dist
- powerdns-admin
- python313Packages.django-auth-ldap
- python313Packages.django-auth-ldap.dist
- python313Packages.dogtag-pki
- python313Packages.dogtag-pki.dist
- python313Packages.flask-simpleldap
- python313Packages.flask-simpleldap.dist
- python313Packages.ldappool
- python313Packages.ldappool.dist
- python313Packages.python-ldap
- python313Packages.python-ldap.dist
- python313Packages.sss
- python314Packages.django-auth-ldap
- python314Packages.django-auth-ldap.dist
- python314Packages.dogtag-pki
- python314Packages.dogtag-pki.dist
- python314Packages.flask-simpleldap
- python314Packages.flask-simpleldap.dist
- python314Packages.ldappool
- python314Packages.ldappool.dist
- python314Packages.python-ldap
- python314Packages.python-ldap.dist
- python314Packages.sss
- silenthound
- sssd
- sssd.debug
- sssd.dev
- sssd.man
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

calibre-web
<pre>adding &#x27;calibreweb/cps/translations/zh_Hant_TW/LC_MESSAGES/messages.po&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/licenses/LICENSE&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/METADATA&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/WHEEL&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/entry_points.txt&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/top_level.txt&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built calibreweb-0.6.27b0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/calibreweb-0.6.27b0...OK
Repacking wheel as ./calibreweb-0.6.27b0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for calibreweb-0.6.27b0-py3-none-any.whl
  - wand&lt;0.7.0,&gt;=0.4.4 not satisfied by version 0.7.0</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- oncall
- oncall.dist

  :x: 3 packages failed to build:

- calibre-web
- calibre-web.dist
- freeipa

  :white_check_mark: 47 packages built:

- adenum
- autofs5
- canaille
- canaille.dist
- conpass
- conpass.dist
- ldapmonitor
- mealie
- mealie.dist
- mediagoblin
- mediagoblin.dist
- odoo18
- odoo18.dist
- odoo19
- odoo19.dist
- powerdns-admin
- python313Packages.django-auth-ldap
- python313Packages.django-auth-ldap.dist
- python313Packages.dogtag-pki
- python313Packages.dogtag-pki.dist
- python313Packages.flask-simpleldap
- python313Packages.flask-simpleldap.dist
- python313Packages.ldappool
- python313Packages.ldappool.dist
- python313Packages.python-ldap
- python313Packages.python-ldap.dist
- python313Packages.sss
- python314Packages.django-auth-ldap
- python314Packages.django-auth-ldap.dist
- python314Packages.dogtag-pki
- python314Packages.dogtag-pki.dist
- python314Packages.flask-simpleldap
- python314Packages.flask-simpleldap.dist
- python314Packages.ldappool
- python314Packages.ldappool.dist
- python314Packages.python-ldap
- python314Packages.python-ldap.dist
- python314Packages.sss
- silenthound
- sssd
- sssd.debug
- sssd.dev
- sssd.man
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static

---

Error logs: `aarch64-linux`

calibre-web
<pre>adding &#x27;calibreweb/cps/translations/zh_Hant_TW/LC_MESSAGES/messages.po&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/licenses/LICENSE&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/METADATA&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/WHEEL&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/entry_points.txt&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/top_level.txt&#x27;
adding &#x27;calibreweb-0.6.27b0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built calibreweb-0.6.27b0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/calibreweb-0.6.27b0...OK
Repacking wheel as ./calibreweb-0.6.27b0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for calibreweb-0.6.27b0-py3-none-any.whl
  - wand&lt;0.7.0,&gt;=0.4.4 not satisfied by version 0.7.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- oncall
- oncall.dist

  :x: 37 packages failed to build:

- adenum
- calibre-web
- calibre-web.dist
- conpass
- conpass.dist
- ldapmonitor
- mealie
- mealie.dist
- mediagoblin
- mediagoblin.dist
- odoo18
- odoo18.dist
- odoo19
- odoo19.dist
- powerdns-admin
- python313Packages.django-auth-ldap
- python313Packages.django-auth-ldap.dist
- python313Packages.dogtag-pki
- python313Packages.dogtag-pki.dist
- python313Packages.flask-simpleldap
- python313Packages.flask-simpleldap.dist
- python313Packages.ldappool
- python313Packages.ldappool.dist
- python313Packages.python-ldap
- python313Packages.python-ldap.dist
- python314Packages.django-auth-ldap
- python314Packages.django-auth-ldap.dist
- python314Packages.dogtag-pki
- python314Packages.dogtag-pki.dist
- python314Packages.flask-simpleldap
- python314Packages.flask-simpleldap.dist
- python314Packages.ldappool
- python314Packages.ldappool.dist
- python314Packages.python-ldap
- python314Packages.python-ldap.dist
- silenthound
- tandoor-recipes

---

Error logs: `x86_64-darwin`

python313Packages.python-ldap
<pre>ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_async_search_no_such_object_exception_contains_message_id - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_attrlist_accepts_unicode - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_false - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_invalidattr - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_notfound - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_true - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_true_exception_contains_message_id - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_dse - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_filterstr_accepts_unicode - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_find_unique_entry - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_get_tls_peercert - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_multiple_starttls - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_passwd_s - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_reject_bytes_base - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_accepts_unicode_dn - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_keys_are_text - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_subschema - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_simple_bind_noarg - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_slapadd - RuntimeError: slapd did not start properly
= 2 failed, 101 passed, 1 deselected, 1 xfailed, 150 errors in 515.76s (0:08:35) =</pre>

python314Packages.python-ldap
<pre>ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_async_search_no_such_object_exception_contains_message_id - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_attrlist_accepts_unicode - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_false - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_invalidattr - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_notfound - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_true - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_true_exception_contains_message_id - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_dse - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_filterstr_accepts_unicode - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_find_unique_entry - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_get_tls_peercert - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_multiple_starttls - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_passwd_s - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_reject_bytes_base - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_accepts_unicode_dn - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_keys_are_text - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_subschema - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_simple_bind_noarg - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_slapadd - RuntimeError: slapd did not start properly
= 2 failed, 101 passed, 1 deselected, 1 xfailed, 150 errors in 522.83s (0:08:42) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- oncall
- oncall.dist

  :x: 33 packages failed to build:

- adenum
- calibre-web
- calibre-web.dist
- conpass
- conpass.dist
- ldapmonitor
- mealie
- mealie.dist
- mediagoblin
- mediagoblin.dist
- powerdns-admin
- python313Packages.django-auth-ldap
- python313Packages.django-auth-ldap.dist
- python313Packages.dogtag-pki
- python313Packages.dogtag-pki.dist
- python313Packages.flask-simpleldap
- python313Packages.flask-simpleldap.dist
- python313Packages.ldappool
- python313Packages.ldappool.dist
- python313Packages.python-ldap
- python313Packages.python-ldap.dist
- python314Packages.django-auth-ldap
- python314Packages.django-auth-ldap.dist
- python314Packages.dogtag-pki
- python314Packages.dogtag-pki.dist
- python314Packages.flask-simpleldap
- python314Packages.flask-simpleldap.dist
- python314Packages.ldappool
- python314Packages.ldappool.dist
- python314Packages.python-ldap
- python314Packages.python-ldap.dist
- silenthound
- tandoor-recipes

---

Error logs: `aarch64-darwin`

python313Packages.python-ldap
<pre>ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_async_search_no_such_object_exception_contains_message_id - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_attrlist_accepts_unicode - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_false - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_invalidattr - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_notfound - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_true - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_true_exception_contains_message_id - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_dse - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_filterstr_accepts_unicode - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_find_unique_entry - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_get_tls_peercert - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_multiple_starttls - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_passwd_s - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_reject_bytes_base - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_accepts_unicode_dn - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_keys_are_text - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_subschema - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_simple_bind_noarg - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_slapadd - RuntimeError: slapd did not start properly
= 2 failed, 101 passed, 1 deselected, 1 xfailed, 150 errors in 491.58s (0:08:11) =</pre>

python314Packages.python-ldap
<pre>ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_async_search_no_such_object_exception_contains_message_id - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_attrlist_accepts_unicode - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_false - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_invalidattr - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_notfound - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_s_true - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_compare_true_exception_contains_message_id - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_dse - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_filterstr_accepts_unicode - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_find_unique_entry - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_get_tls_peercert - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_multiple_starttls - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_passwd_s - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_reject_bytes_base - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_accepts_unicode_dn - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_keys_are_text - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_search_subschema - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_simple_bind_noarg - RuntimeError: slapd did not start properly
ERROR Tests/t_ldapobject.py::Test03_SimpleLDAPObjectWithFileno::test_slapadd - RuntimeError: slapd did not start properly
= 2 failed, 101 passed, 1 deselected, 1 xfailed, 150 errors in 492.54s (0:08:12) =</pre>
