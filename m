From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beets-alternatives: 0.14.0 -> 0.14.1
Date: Fri, 24 Apr 2026 02:27:01 +0000
Message-ID: <509360.c4310122600@nixpkgs.nixlore.dev>
In-Reply-To: <509360@nixpkgs.nixlore.dev>
References: <509360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509360#issuecomment-4310122600
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509360`
Commit: `980be68225843fef052e1d395f873e9dad2b30d6`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist

---

Error logs: `x86_64-linux`

python313Packages.beets-alternatives
<pre>Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/g46p6gafra87dhpn6rc3p86z81j4x7ly-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/0zxddbx7ahy3h0grv808350cyzd8maq8-8b75974636897aabcf2ca75fb0987f7beb68f50f.patch
patching file test/cli_test.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file test/cli_test.py.rej</pre>

---

Error logs: `aarch64-linux`

python313Packages.beets-alternatives
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/g46p6gafra87dhpn6rc3p86z81j4x7ly-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
applying patch /nix/store/0zxddbx7ahy3h0grv808350cyzd8maq8-8b75974636897aabcf2ca75fb0987f7beb68f50f.patch
patching file test/cli_test.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file test/cli_test.py.rej</pre>

---

Error logs: `x86_64-darwin`

python313Packages.beets-alternatives
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/g46p6gafra87dhpn6rc3p86z81j4x7ly-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
applying patch /nix/store/0zxddbx7ahy3h0grv808350cyzd8maq8-8b75974636897aabcf2ca75fb0987f7beb68f50f.patch
patching file test/cli_test.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file test/cli_test.py.rej</pre>

---

Error logs: `aarch64-darwin`

python313Packages.beets-alternatives
<pre>Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/g46p6gafra87dhpn6rc3p86z81j4x7ly-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
applying patch /nix/store/0zxddbx7ahy3h0grv808350cyzd8maq8-8b75974636897aabcf2ca75fb0987f7beb68f50f.patch
patching file test/cli_test.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file test/cli_test.py.rej</pre>
