From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security: 5.8.2 -> 5.9.4
Date: Wed, 09 Dec 2026 18:18:12 +0000
Message-ID: <599951.c7561309662@nixpkgs.nixlore.dev>
In-Reply-To: <599951@nixpkgs.nixlore.dev>
References: <599951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599951#issuecomment-7561309662
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599951`
Commit: `92f0e4f0f926ddb295abb0797c1ad18517acdbcd`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- pgadmin4
- pgadmin4-desktopmode

  ✅ 2 packages built:

- python313Packages.flask-security
- python314Packages.flask-security

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- pgadmin4
- pgadmin4-desktopmode

  ✅ 2 packages built:

- python313Packages.flask-security
- python314Packages.flask-security

---

pgadmin4
<pre>        exec(code, namespace)  # NoQA: S102
        ~~~~^^^^^^^^^^^^^^^^^
      File &quot;/build/source/docs/en_US/conf.py&quot;, line 25, in &lt;module&gt;
        import config
      File &quot;/build/source/docs/en_US/../../web/config.py&quot;, line 33, in &lt;module&gt;
        from pgadmin.utils import env, IS_WIN, fs_short_path
      File &quot;/build/source/web/pgadmin/__init__.py&quot;, line 44, in &lt;module&gt;
        from pgadmin.utils import PgAdminModule, driver, KeyManager, heartbeat, \
            remove_inherited_libpq_credentials
      File &quot;/build/source/web/pgadmin/utils/__init__.py&quot;, line 25, in &lt;module&gt;
        from flask_security.utils import get_post_login_redirect, \
            get_post_logout_redirect
    ImportError: cannot import name &#x27;get_post_login_redirect&#x27; from &#x27;flask_security.utils&#x27; (/nix/store/j78ay7mslar0pz0x536yiycmn3wnll4x-python3.14-flask-security-5.9.4/lib/python3.14/site-packages/flask_security/utils.py)

The full traceback has been saved in:
/build/sphinx-err-07zlohg6.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

pgadmin4-desktopmode
<pre>        exec(code, namespace)  # NoQA: S102
        ~~~~^^^^^^^^^^^^^^^^^
      File &quot;/build/source/docs/en_US/conf.py&quot;, line 25, in &lt;module&gt;
        import config
      File &quot;/build/source/docs/en_US/../../web/config.py&quot;, line 33, in &lt;module&gt;
        from pgadmin.utils import env, IS_WIN, fs_short_path
      File &quot;/build/source/web/pgadmin/__init__.py&quot;, line 44, in &lt;module&gt;
        from pgadmin.utils import PgAdminModule, driver, KeyManager, heartbeat, \
            remove_inherited_libpq_credentials
      File &quot;/build/source/web/pgadmin/utils/__init__.py&quot;, line 25, in &lt;module&gt;
        from flask_security.utils import get_post_login_redirect, \
            get_post_logout_redirect
    ImportError: cannot import name &#x27;get_post_login_redirect&#x27; from &#x27;flask_security.utils&#x27; (/nix/store/j78ay7mslar0pz0x536yiycmn3wnll4x-python3.14-flask-security-5.9.4/lib/python3.14/site-packages/flask_security/utils.py)

The full traceback has been saved in:
/build/sphinx-err-urx65miv.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

---

pgadmin4
<pre>        exec(code, namespace)  # NoQA: S102
        ~~~~^^^^^^^^^^^^^^^^^
      File &quot;/nix/var/nix/b/3am13pwpi06rpd56g5cb20lkqq/source/docs/en_US/conf.py&quot;, line 25, in &lt;module&gt;
        import config
      File &quot;/nix/var/nix/b/3am13pwpi06rpd56g5cb20lkqq/source/docs/en_US/../../web/config.py&quot;, line 33, in &lt;module&gt;
        from pgadmin.utils import env, IS_WIN, fs_short_path
      File &quot;/nix/var/nix/b/3am13pwpi06rpd56g5cb20lkqq/source/web/pgadmin/__init__.py&quot;, line 44, in &lt;module&gt;
        from pgadmin.utils import PgAdminModule, driver, KeyManager, heartbeat, \
            remove_inherited_libpq_credentials
      File &quot;/nix/var/nix/b/3am13pwpi06rpd56g5cb20lkqq/source/web/pgadmin/utils/__init__.py&quot;, line 25, in &lt;module&gt;
        from flask_security.utils import get_post_login_redirect, \
            get_post_logout_redirect
    ImportError: cannot import name &#x27;get_post_login_redirect&#x27; from &#x27;flask_security.utils&#x27; (/nix/store/az1hwih3yg0ya3jk30mxbrfmhbx4lcp3-python3.14-flask-security-5.9.4/lib/python3.14/site-packages/flask_security/utils.py)

The full traceback has been saved in:
/nix/var/nix/b/3am13pwpi06rpd56g5cb20lkqq/sphinx-err-trv129zb.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>

pgadmin4-desktopmode
<pre>        exec(code, namespace)  # NoQA: S102
        ~~~~^^^^^^^^^^^^^^^^^
      File &quot;/nix/var/nix/b/3hc97c01987mdvk67mp9iyp721/source/docs/en_US/conf.py&quot;, line 25, in &lt;module&gt;
        import config
      File &quot;/nix/var/nix/b/3hc97c01987mdvk67mp9iyp721/source/docs/en_US/../../web/config.py&quot;, line 33, in &lt;module&gt;
        from pgadmin.utils import env, IS_WIN, fs_short_path
      File &quot;/nix/var/nix/b/3hc97c01987mdvk67mp9iyp721/source/web/pgadmin/__init__.py&quot;, line 44, in &lt;module&gt;
        from pgadmin.utils import PgAdminModule, driver, KeyManager, heartbeat, \
            remove_inherited_libpq_credentials
      File &quot;/nix/var/nix/b/3hc97c01987mdvk67mp9iyp721/source/web/pgadmin/utils/__init__.py&quot;, line 25, in &lt;module&gt;
        from flask_security.utils import get_post_login_redirect, \
            get_post_logout_redirect
    ImportError: cannot import name &#x27;get_post_login_redirect&#x27; from &#x27;flask_security.utils&#x27; (/nix/store/az1hwih3yg0ya3jk30mxbrfmhbx4lcp3-python3.14-flask-security-5.9.4/lib/python3.14/site-packages/flask_security/utils.py)

The full traceback has been saved in:
/nix/var/nix/b/3hc97c01987mdvk67mp9iyp721/sphinx-err-pawmnj9o.log

To report this error to the developers, please open an issue at &lt;https://github.com/sphinx-doc/sphinx/issues/&gt;. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.</pre>
