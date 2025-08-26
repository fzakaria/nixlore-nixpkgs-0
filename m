From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tyro: 0.9.27 -> 0.9.28
Date: Tue, 26 Aug 2025 09:49:38 +0000
Message-ID: <437064.c3223456929@nixpkgs.nixlore.dev>
In-Reply-To: <437064@nixpkgs.nixlore.dev>
References: <437064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437064#issuecomment-3223456929
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437064`
Commit: `16e65393cf4921dbe61e0c75ee7473fe6302de33`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist

  :white_check_mark: 2 packages built:

- python312Packages.tyro
- python312Packages.tyro.dist

---

Error logs: `x86_64-linux`

python312Packages.unsloth-zoo
<pre>Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/j5ih6rdvqifgm8h8g62qlz5jdwrn8sac-unsloth_zoo-2025.8.1.tar.gz
source root is unsloth_zoo-2025.8.1
setting SOURCE_DATE_EPOCH to timestamp 1754131037 of file "unsloth_zoo-2025.8.1/setup.cfg"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/j0rhdpyhb66494bzmi5a6wah1jwk8v5r-dont-require-unsloth.patch
patching file unsloth_zoo/__init__.py
Hunk #1 succeeded at 60 with fuzz 1 (offset 43 lines).
Hunk #2 FAILED at 26.
1 out of 2 hunks FAILED -- saving rejects to file unsloth_zoo/__init__.py.rej</pre>
