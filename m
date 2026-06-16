From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.comet-ml: 3.55.0 -> 3.58.1
Date: Tue, 16 Jun 2026 16:27:53 +0000
Message-ID: <532236.c4721007469@nixpkgs.nixlore.dev>
In-Reply-To: <532236@nixpkgs.nixlore.dev>
References: <532236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532236#issuecomment-4721007469
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532236`
Commit: `1b6b93bd2b93894c79b2f1b80f46960a1715ef65`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.executorch

  :white_check_mark: 5 packages built:

- python313Packages.comet-ml
- python313Packages.cometx
- python313Packages.torchtune
- python314Packages.comet-ml
- python314Packages.cometx

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.comet-ml
- python313Packages.cometx
- python314Packages.comet-ml
- python314Packages.cometx

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- python313Packages.comet-ml
- python314Packages.comet-ml

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- python313Packages.comet-ml
- python313Packages.cometx
- python313Packages.torchtune
- python314Packages.comet-ml
- python314Packages.cometx

---

python313Packages.executorch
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/j6c8m808j5phgqb3mnsrxhzxv5abn29s-executorch
source root is executorch
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;executorch/zephyr/samples/mv2-ethosu/src/mv2_input.h&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation python3.13-executorch-1.3.1: ERROR: pattern self.assertEqual\(pytorch_tokenizers.__version__\,\ \&quot;0.1.0\&quot;\) doesn&#x27;t match anything in file &#x27;extension/llm/tokenizers/test/test_python_bindings.py&#x27;</pre>
