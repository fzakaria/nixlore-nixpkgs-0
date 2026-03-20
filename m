From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tyro: 1.0.8 -> 1.0.10
Date: Fri, 20 Mar 2026 18:18:18 +0000
Message-ID: <501670.c4100103127@nixpkgs.nixlore.dev>
In-Reply-To: <501670@nixpkgs.nixlore.dev>
References: <501670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501670#issuecomment-4100103127
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501670`
Commit: `0729df29d65c8b0b0bd7fd2b638c9ac5f3132af3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist

  :white_check_mark: 4 packages built:

- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.tyro
- python313Packages.tyro.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist

  :white_check_mark: 4 packages built:

- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.tyro
- python313Packages.tyro.dist

---

Error logs: `x86_64-linux`

python313Packages.unsloth-zoo
<pre>Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/p3s3pbr862x8a3g83576dd2a36j3swqc-unsloth_zoo-2026.1.3.tar.gz
source root is unsloth_zoo-2026.1.3
setting SOURCE_DATE_EPOCH to timestamp 1768486551 of file &quot;unsloth_zoo-2026.1.3/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/10qmhvllmjncv0kxms7sp3krc6b65x1z-dont-require-unsloth.patch
patching file unsloth_zoo/__init__.py
Hunk #1 FAILED at 64.
Hunk #2 FAILED at 75.
2 out of 2 hunks FAILED -- saving rejects to file unsloth_zoo/__init__.py.rej</pre>

---

Error logs: `aarch64-linux`

python313Packages.unsloth-zoo
<pre>Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/p3s3pbr862x8a3g83576dd2a36j3swqc-unsloth_zoo-2026.1.3.tar.gz
source root is unsloth_zoo-2026.1.3
setting SOURCE_DATE_EPOCH to timestamp 1768486551 of file &quot;unsloth_zoo-2026.1.3/setup.cfg&quot;
Running phase: patchPhase
applying patch /nix/store/10qmhvllmjncv0kxms7sp3krc6b65x1z-dont-require-unsloth.patch
patching file unsloth_zoo/__init__.py
Hunk #1 FAILED at 64.
Hunk #2 FAILED at 75.
2 out of 2 hunks FAILED -- saving rejects to file unsloth_zoo/__init__.py.rej</pre>
