From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq-core: 1.5.0 -> 1.6.0
Date: Mon, 04 Aug 2025 17:19:04 +0000
Message-ID: <427741.c3151698810@nixpkgs.nixlore.dev>
In-Reply-To: <427741@nixpkgs.nixlore.dev>
References: <427741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427741#issuecomment-3151698810
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427741`
Commit: `1779e2ff644161a924d4d869705fffe7f6b743d8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.cirq
- python312Packages.cirq-rigetti
- python312Packages.cirq-rigetti.dist
- python312Packages.cirq.dist

  :white_check_mark: 28 packages built:

- python312Packages.cirq-aqt
- python312Packages.cirq-aqt.dist
- python312Packages.cirq-core
- python312Packages.cirq-core.dist
- python312Packages.cirq-google
- python312Packages.cirq-google.dist
- python312Packages.cirq-ionq
- python312Packages.cirq-ionq.dist
- python312Packages.cirq-pasqal
- python312Packages.cirq-pasqal.dist
- python312Packages.cirq-web
- python312Packages.cirq-web.dist
- python312Packages.stim
- python312Packages.stim.dist
- python313Packages.cirq-aqt
- python313Packages.cirq-aqt.dist
- python313Packages.cirq-core
- python313Packages.cirq-core.dist
- python313Packages.cirq-google
- python313Packages.cirq-google.dist
- python313Packages.cirq-ionq
- python313Packages.cirq-ionq.dist
- python313Packages.cirq-pasqal
- python313Packages.cirq-pasqal.dist
- python313Packages.cirq-web
- python313Packages.cirq-web.dist
- python313Packages.stim
- python313Packages.stim.dist

---

Error logs: `x86_64-linux`

python312Packages.cirq-rigetti
<pre>Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/mn8xqy40hwxd15ib1ay3vm0wqwvgqicd-source
source root is source/cirq-rigetti
chmod: cannot access 'source/cirq-rigetti': No such file or directory</pre>
