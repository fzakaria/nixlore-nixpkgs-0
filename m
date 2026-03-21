From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ds-store: fix build
Date: Sat, 21 Mar 2026 23:00:35 +0000
Message-ID: <501479.c4104742371@nixpkgs.nixlore.dev>
In-Reply-To: <501479@nixpkgs.nixlore.dev>
References: <501479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501479#issuecomment-4104742371
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cx-freeze failure looks unrelated.

## `nixpkgs-review` result for [#501479](https://github.com/NixOS/nixpkgs/pull/501479)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501479`
Commit: [`182c86ebbb88f4049a024ca78af437714e2750e3`](https://github.com/NixOS/nixpkgs/commit/182c86ebbb88f4049a024ca78af437714e2750e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/182c86ebbb88f4049a024ca78af437714e2750e3..pull/501479/head))
Merge: [`cb36fcb90b9c05bed9a9334ccf1f34a43a8066ee`](https://github.com/NixOS/nixpkgs/commit/cb36fcb90b9c05bed9a9334ccf1f34a43a8066ee)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23390492198

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ds-store
- python313Packages.ds-store.dist
- python314Packages.ds-store
- python314Packages.ds-store.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ds-store
- python313Packages.ds-store.dist
- python314Packages.ds-store
- python314Packages.ds-store.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.cx-freeze
- python313Packages.cx-freeze.dist
- python314Packages.cx-freeze
- python314Packages.cx-freeze.dist

  :white_check_mark: 8 packages built:

- python313Packages.dmgbuild
- python313Packages.dmgbuild.dist
- python313Packages.ds-store
- python313Packages.ds-store.dist
- python314Packages.dmgbuild
- python314Packages.dmgbuild.dist
- python314Packages.ds-store
- python314Packages.ds-store.dist

---

Error logs: `x86_64-darwin`

python313Packages.cx-freeze
<pre>Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/riv4x7p64zk8cqd4lsv01iz47apm3rib-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/test_winversioninfo.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/wbmxfvb84vmz38vbn7gjf167vhii2j4s-fix-tests-relative-path.patch
patching file tests/conftest.py
Hunk #1 FAILED at 46.
1 out of 1 hunk FAILED -- saving rejects to file tests/conftest.py.rej</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.cx-freeze
- python313Packages.cx-freeze.dist
- python314Packages.cx-freeze
- python314Packages.cx-freeze.dist

  :white_check_mark: 8 packages built:

- python313Packages.dmgbuild
- python313Packages.dmgbuild.dist
- python313Packages.ds-store
- python313Packages.ds-store.dist
- python314Packages.dmgbuild
- python314Packages.dmgbuild.dist
- python314Packages.ds-store
- python314Packages.ds-store.dist

---

Error logs: `aarch64-darwin`

python313Packages.cx-freeze
<pre>Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/riv4x7p64zk8cqd4lsv01iz47apm3rib-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/test_winversioninfo.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/wbmxfvb84vmz38vbn7gjf167vhii2j4s-fix-tests-relative-path.patch
patching file tests/conftest.py
Hunk #1 FAILED at 46.
1 out of 1 hunk FAILED -- saving rejects to file tests/conftest.py.rej</pre>
