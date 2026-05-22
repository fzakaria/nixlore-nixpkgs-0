From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulsectl: modernize and migrate to pyproject
Date: Fri, 22 May 2026 02:52:11 +0000
Message-ID: <522892.c4514572583@nixpkgs.nixlore.dev>
In-Reply-To: <522892@nixpkgs.nixlore.dev>
References: <522892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522892#issuecomment-4514572583
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522892`
Commit: `b9e0265f2f8d201dd56a9fbecf897feaa4ab4b9e`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python314Packages.qtile
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist
- python314Packages.qtile.dist

  :white_check_mark: 31 packages built:

- caffeine-ng
- discover-overlay
- discover-overlay.dist
- patray
- patray.dist
- pulsemeeter
- pulsemeeter.dist
- python313Packages.pulsectl
- python313Packages.pulsectl-asyncio
- python313Packages.pulsectl-asyncio.dist
- python313Packages.pulsectl.dist
- python313Packages.qtile
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python313Packages.qtile.dist
- python313Packages.sendspin
- python313Packages.sendspin.dist
- python314Packages.pulsectl
- python314Packages.pulsectl-asyncio
- python314Packages.pulsectl-asyncio.dist
- python314Packages.pulsectl.dist
- python314Packages.sendspin
- python314Packages.sendspin.dist
- recapp
- streamcontroller
- tauon
- tauon.dist
- volctl
- volctl.dist

---

Error logs: `x86_64-linux`

python314Packages.qtile
<pre>  /nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=1147) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

test/layouts/test_common.py: 28 warnings
test/test_sh.py: 3 warnings
test/test_swallow.py: 1 warning
test/test_when.py: 1 warning
test/test_window.py: 20 warnings
test/widgets/test_base.py: 7 warnings
  /nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=1144) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

test/layouts/test_common.py: 28 warnings
  /nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=1156) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_window.py::test_bring_front_click[1-x11-ManagerConfig-False] - AssertionError: assert &#x27;one&#x27; == &#x27;two&#x27;
===== 1 failed, 1360 passed, 27 skipped, 874 warnings in 254.01s (0:04:14) =====</pre>
