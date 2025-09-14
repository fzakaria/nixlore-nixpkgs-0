From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.quil: 0.16.0 -> 0.17.0
Date: Sun, 14 Sep 2025 06:29:18 +0000
Message-ID: <441627.c3289264213@nixpkgs.nixlore.dev>
In-Reply-To: <441627@nixpkgs.nixlore.dev>
References: <441627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441627#issuecomment-3289264213
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441627`
Commit: `cb43406f18acaaa150fc26666334faf323938359`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.cirq
- python312Packages.cirq-rigetti
- python312Packages.cirq-rigetti.dist
- python312Packages.cirq.dist

  :white_check_mark: 6 packages built:

- python312Packages.pyquil
- python312Packages.pyquil.dist
- python312Packages.qcs-sdk-python
- python312Packages.qcs-sdk-python.dist
- python312Packages.quil
- python312Packages.quil.dist

---

Error logs: `aarch64-linux`

python312Packages.cirq-rigetti
<pre>copying path &#x27;/nix/store/mdhbdxhdc3mwpr8qz68lzdbbsfwcq0v5-python3.12-cirq-core-1.6.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
Sourcing python-remove-tests-dir-hook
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
unpacking source archive /nix/store/mn8xqy40hwxd15ib1ay3vm0wqwvgqicd-source
source root is source/cirq-rigetti
chmod: cannot access &#x27;source/cirq-rigetti&#x27;: No such file or directory</pre>
