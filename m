From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ledgerblue: fix by dropping unused `future` dep
Date: Wed, 21 Jan 2026 00:18:00 +0000
Message-ID: <438702.c3775546074@nixpkgs.nixlore.dev>
In-Reply-To: <438702@nixpkgs.nixlore.dev>
References: <438702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438702#issuecomment-3775546074
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438702`
Commit: [`dc06a0111f776a15c951439321ab1e25670f7e9a`](https://github.com/NixOS/nixpkgs/commit/dc06a0111f776a15c951439321ab1e25670f7e9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc06a0111f776a15c951439321ab1e25670f7e9a..pull/438702/head))
Merge: [`db72eda675bd26503147b56d1f830a67f73c4a5d`](https://github.com/NixOS/nixpkgs/commit/db72eda675bd26503147b56d1f830a67f73c4a5d)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21192102785

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- ledger-agent
- ledger-agent.dist
- python313Packages.ledger-agent
- python313Packages.ledger-agent.dist
- python314Packages.ledger-agent
- python314Packages.ledger-agent.dist

  :white_check_mark: 4 packages built:

- python313Packages.ledgerblue
- python313Packages.ledgerblue.dist
- python314Packages.ledgerblue
- python314Packages.ledgerblue.dist

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- ledger-agent
- ledger-agent.dist
- python313Packages.ledger-agent
- python313Packages.ledger-agent.dist
- python314Packages.ledger-agent
- python314Packages.ledger-agent.dist

  :white_check_mark: 4 packages built:

- python313Packages.ledgerblue
- python313Packages.ledgerblue.dist
- python314Packages.ledgerblue
- python314Packages.ledgerblue.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.ledgerblue
- python313Packages.ledgerblue.dist
- python314Packages.ledgerblue
- python314Packages.ledgerblue.dist

---

Error logs: `x86_64-darwin`

python313Packages.ledgerblue
<pre>adding &#x27;ledgerblue/verifyEndorsement2.py&#x27;
adding &#x27;ledgerblue/vss.py&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/licenses/LICENSE&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/METADATA&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/WHEEL&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/top_level.txt&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built ledgerblue-0.1.55-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-4057-3222704690/ledgerblue-0.1.55/dist /nix/build/nix-4057-3222704690/ledgerblue-0.1.55
Unpacking to: unpacked/ledgerblue-0.1.55...OK
Repacking wheel as ./ledgerblue-0.1.55-py3-none-any.whl...OK
/nix/build/nix-4057-3222704690/ledgerblue-0.1.55
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ledgerblue-0.1.55-py3-none-any.whl
  - bleak not installed</pre>

python314Packages.ledgerblue
<pre>adding &#x27;ledgerblue/verifyEndorsement2.py&#x27;
adding &#x27;ledgerblue/vss.py&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/licenses/LICENSE&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/METADATA&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/WHEEL&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/top_level.txt&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built ledgerblue-0.1.55-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-4057-3222704691/ledgerblue-0.1.55/dist /nix/build/nix-4057-3222704691/ledgerblue-0.1.55
Unpacking to: unpacked/ledgerblue-0.1.55...OK
Repacking wheel as ./ledgerblue-0.1.55-py3-none-any.whl...OK
/nix/build/nix-4057-3222704691/ledgerblue-0.1.55
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ledgerblue-0.1.55-py3-none-any.whl
  - bleak not installed</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.ledgerblue
- python313Packages.ledgerblue.dist
- python314Packages.ledgerblue
- python314Packages.ledgerblue.dist

---

Error logs: `aarch64-darwin`

python313Packages.ledgerblue
<pre>adding &#x27;ledgerblue/verifyEndorsement2.py&#x27;
adding &#x27;ledgerblue/vss.py&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/licenses/LICENSE&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/METADATA&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/WHEEL&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/top_level.txt&#x27;
adding &#x27;ledgerblue-0.1.55.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built ledgerblue-0.1.55-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-5092-1238484257/ledgerblue-0.1.55/dist /nix/build/nix-5092-1238484257/ledgerblue-0.1.55
Unpacking to: unpacked/ledgerblue-0.1.55...OK
Repacking wheel as ./ledgerblue-0.1.55-py3-none-any.whl...OK
/nix/build/nix-5092-1238484257/ledgerblue-0.1.55
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ledgerblue-0.1.55-py3-none-any.whl
  - bleak not installed</pre>
