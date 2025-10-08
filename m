From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: fix build against CMake >= 3.10
Date: Wed, 08 Oct 2025 11:07:24 +0000
Message-ID: <449708.c3381005695@nixpkgs.nixlore.dev>
In-Reply-To: <449708@nixpkgs.nixlore.dev>
References: <449708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449708#issuecomment-3381005695
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449708`
Commit: [`5330151582ec04fc35df6a0ff484063d48d64241`](https://github.com/NixOS/nixpkgs/commit/5330151582ec04fc35df6a0ff484063d48d64241) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5330151582ec04fc35df6a0ff484063d48d64241..pull/449708/head))
Merge: [`1309262d2f1fff4c47004db3a28110c9b7f12441`](https://github.com/NixOS/nixpkgs/commit/1309262d2f1fff4c47004db3a28110c9b7f12441)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18341465365

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- ledger
- ledger-autosync
- ledger-autosync.dist
- ledger.dev
- python312Packages.ledger (python312Packages.ledger.dev, python312Packages.ledger.py)
- python313Packages.ledger (python313Packages.ledger.dev, python313Packages.ledger.py)

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- ledger
- ledger-autosync
- ledger-autosync.dist
- ledger.dev
- python312Packages.ledger (python312Packages.ledger.dev, python312Packages.ledger.py)
- python313Packages.ledger (python313Packages.ledger.dev, python313Packages.ledger.py)

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ledger-autosync
- ledger-autosync.dist

  :white_check_mark: 4 packages built:

- ledger
- ledger.dev
- python312Packages.ledger (python312Packages.ledger.dev, python312Packages.ledger.py)
- python313Packages.ledger (python313Packages.ledger.dev, python313Packages.ledger.py)

---

Error logs: `x86_64-darwin`

ledger-autosync
<pre>
The above exception was the direct cause of the following exception:
tests/test_weird_ofx.py:24: in &lt;module&gt;
    from ofxclient.config import OfxConfig
/nix/store/i4f61rgqa8zyil2az88fa5lyh1vdjm1q-python3.13-ofxclient-2.0.3/lib/python3.13/site-packages/ofxclient/config.py:12: in &lt;module&gt;
    keyring.get_password(&#x27;is-backend&#x27;, &#x27;configured?&#x27;)
/nix/store/rvyk43pvq6kfrkkfg17cyvfbhk0kkvap-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/core.py:63: in get_password
    return get_keyring().get_password(service_name, username)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/rvyk43pvq6kfrkkfg17cyvfbhk0kkvap-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:21: in wrapper
    return func(self, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/rvyk43pvq6kfrkkfg17cyvfbhk0kkvap-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:67: in get_password
    raise KeyringError(f&quot;Can&#x27;t get password from keychain: {e}&quot;) from e
E   keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unknown Error&#x27;)
=========================== short test summary info ============================
ERROR tests/test_cli.py - keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unkno...
ERROR tests/test_weird_ofx.py - keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unkno...
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 1.53s ===============================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ledger-autosync
- ledger-autosync.dist

  :white_check_mark: 4 packages built:

- ledger
- ledger.dev
- python312Packages.ledger (python312Packages.ledger.dev, python312Packages.ledger.py)
- python313Packages.ledger (python313Packages.ledger.dev, python313Packages.ledger.py)

---

Error logs: `aarch64-darwin`

ledger-autosync
<pre>
The above exception was the direct cause of the following exception:
tests/test_weird_ofx.py:24: in &lt;module&gt;
    from ofxclient.config import OfxConfig
/nix/store/rdxrd0j49gljz653gprdyf87yiw78r23-python3.13-ofxclient-2.0.3/lib/python3.13/site-packages/ofxclient/config.py:12: in &lt;module&gt;
    keyring.get_password(&#x27;is-backend&#x27;, &#x27;configured?&#x27;)
/nix/store/d7bzg2k0nciqvkq6m2fj4sii482iw0kb-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/core.py:63: in get_password
    return get_keyring().get_password(service_name, username)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/d7bzg2k0nciqvkq6m2fj4sii482iw0kb-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:21: in wrapper
    return func(self, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/d7bzg2k0nciqvkq6m2fj4sii482iw0kb-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:67: in get_password
    raise KeyringError(f&quot;Can&#x27;t get password from keychain: {e}&quot;) from e
E   keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unknown Error&#x27;)
=========================== short test summary info ============================
ERROR tests/test_cli.py - keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unkno...
ERROR tests/test_weird_ofx.py - keyring.errors.KeyringError: Can&#x27;t get password from keychain: (-50, &#x27;Unkno...
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 0.42s ===============================</pre>
