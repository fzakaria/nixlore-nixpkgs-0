From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datalad-gooey: apply upstream PR to fix build
Date: Sun, 28 Sep 2025 12:51:34 +0000
Message-ID: <442570.c3343223310@nixpkgs.nixlore.dev>
In-Reply-To: <442570@nixpkgs.nixlore.dev>
References: <442570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442570#issuecomment-3343223310
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442570`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/18074450962

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist

---

Error logs: `x86_64-darwin`

datalad-gooey
<pre>          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/dwa718q19f56rk2pq9hqq0dpddg6pk4v-python3.13-datalad-1.2.1/lib/python3.13/site-packages/datalad/support/keyring_.py:81: in get
    return self._keyring.get_password(self._get_service_name(name), field)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nksh5izvmvhqs42hk0a3wsrhxxx4yf9n-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/core.py:63: in get_password
    return get_keyring().get_password(service_name, username)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nksh5izvmvhqs42hk0a3wsrhxxx4yf9n-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/chainer.py:49: in get_password
    password = keyring.get_password(service, username)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nksh5izvmvhqs42hk0a3wsrhxxx4yf9n-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:21: in wrapper
    return func(self, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nksh5izvmvhqs42hk0a3wsrhxxx4yf9n-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:67: in get_password
    raise KeyringError(f&quot;Can&#x27;t get password from keychain: {e}&quot;) from e
E   keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unknown Error&#x27;)
=========================== short test summary info ============================
ERROR datalad_gooey - keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unkno...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.74s ===============================</pre>

python312Packages.datalad-gooey
<pre>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/v7c2wgvwlir5ffhc6ivl7lkqsljcznkp-python3.12-datalad-1.2.1/lib/python3.12/site-packages/datalad/support/keyring_.py:81: in get
    return self._keyring.get_password(self._get_service_name(name), field)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/13089ldx4pp09xvijzp4f9l5vsipl2j5-python3.12-keyring-25.6.0/lib/python3.12/site-packages/keyring/core.py:63: in get_password
    return get_keyring().get_password(service_name, username)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/13089ldx4pp09xvijzp4f9l5vsipl2j5-python3.12-keyring-25.6.0/lib/python3.12/site-packages/keyring/backends/chainer.py:49: in get_password
    password = keyring.get_password(service, username)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/13089ldx4pp09xvijzp4f9l5vsipl2j5-python3.12-keyring-25.6.0/lib/python3.12/site-packages/keyring/backends/macOS/__init__.py:21: in wrapper
    return func(self, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/13089ldx4pp09xvijzp4f9l5vsipl2j5-python3.12-keyring-25.6.0/lib/python3.12/site-packages/keyring/backends/macOS/__init__.py:67: in get_password
    raise KeyringError(f&quot;Can&#x27;t get password from keychain: {e}&quot;) from e
E   keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unknown Error&#x27;)
=========================== short test summary info ============================
ERROR datalad_gooey - keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unkno...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.62s ===============================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist

---

Error logs: `aarch64-darwin`

datalad-gooey
<pre>          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/mh18sv7m7d3xf85bdi1wlyq3jr3pikyc-python3.13-datalad-1.2.1/lib/python3.13/site-packages/datalad/support/keyring_.py:81: in get
    return self._keyring.get_password(self._get_service_name(name), field)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/core.py:63: in get_password
    return get_keyring().get_password(service_name, username)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/chainer.py:49: in get_password
    password = keyring.get_password(service, username)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:21: in wrapper
    return func(self, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:67: in get_password
    raise KeyringError(f&quot;Can&#x27;t get password from keychain: {e}&quot;) from e
E   keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unknown Error&#x27;)
=========================== short test summary info ============================
ERROR datalad_gooey - keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unkno...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.56s ===============================</pre>

python312Packages.datalad-gooey
<pre>          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/nkxqyrlih6vc5kcb4vaip75mv0jg7sc5-python3.12-datalad-1.2.1/lib/python3.12/site-packages/datalad/support/keyring_.py:81: in get
    return self._keyring.get_password(self._get_service_name(name), field)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/i9x2076cnlfqdp8fy5kdh21v6zzi37hn-python3.12-keyring-25.6.0/lib/python3.12/site-packages/keyring/core.py:63: in get_password
    return get_keyring().get_password(service_name, username)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/i9x2076cnlfqdp8fy5kdh21v6zzi37hn-python3.12-keyring-25.6.0/lib/python3.12/site-packages/keyring/backends/chainer.py:49: in get_password
    password = keyring.get_password(service, username)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/i9x2076cnlfqdp8fy5kdh21v6zzi37hn-python3.12-keyring-25.6.0/lib/python3.12/site-packages/keyring/backends/macOS/__init__.py:21: in wrapper
    return func(self, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/i9x2076cnlfqdp8fy5kdh21v6zzi37hn-python3.12-keyring-25.6.0/lib/python3.12/site-packages/keyring/backends/macOS/__init__.py:67: in get_password
    raise KeyringError(f&quot;Can&#x27;t get password from keychain: {e}&quot;) from e
E   keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unknown Error&#x27;)
=========================== short test summary info ============================
ERROR datalad_gooey - keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unkno...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.56s ===============================</pre>
