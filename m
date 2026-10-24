From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.6.7 -> 7.6.8
Date: Sat, 24 Oct 2026 00:49:41 +0000
Message-ID: <578071.c6377753009@nixpkgs.nixlore.dev>
In-Reply-To: <578071@nixpkgs.nixlore.dev>
References: <578071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578071#issuecomment-6377753009
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578071 --tests`
Commit: `ab6530723ecc4b5ec6c679222c350ef3d37a7b45`

---
### `x86_64-linux`

  ✅ 2 tests built:

- powershell.tests.version
- windmill.tests.apiIntegration

  ✅ 13 packages built:

- powershell
- ilspycmd
- atomic-operator
- powershell-editor-services
- python314Packages.psrpcore
- python314Packages.pypsrp
- python313Packages.psrpcore
- ssh-mitm
- windmill
- evil-winrm-py
- python313Packages.pypsrp
- knowsmore
- netexec

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- windmill.tests.apiIntegration

  ✅ 1 test built:

- powershell.tests.version

  ✅ 13 packages built:

- powershell-editor-services
- powershell
- python314Packages.psrpcore
- python313Packages.psrpcore
- ilspycmd
- atomic-operator
- python313Packages.pypsrp
- python314Packages.pypsrp
- windmill
- evil-winrm-py
- knowsmore
- ssh-mitm
- netexec

---
### `aarch64-darwin`

  ✅ 1 test built:

- powershell.tests.version

  ✅ 3 packages built:

- powershell
- powershell-editor-services
- ilspycmd

---

windmill.tests.apiIntegration
<pre>    ^
  File &quot;/nix/store/98jr11lrf50hv3m19d2skc60jqcifc2d-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 421, in systemctl
    return self.execute(f&quot;systemctl {q}&quot;)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/98jr11lrf50hv3m19d2skc60jqcifc2d-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 927, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/98jr11lrf50hv3m19d2skc60jqcifc2d-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1188, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/98jr11lrf50hv3m19d2skc60jqcifc2d-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1366, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>
