From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 4.15.0 -> 4.16.0
Date: Wed, 29 Oct 2025 18:25:37 +0000
Message-ID: <455772.c3463070113@nixpkgs.nixlore.dev>
In-Reply-To: <455772@nixpkgs.nixlore.dev>
References: <455772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455772#issuecomment-3463070113
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455772`
Commit: [`1f745263f7be6ccee109fc2cd68a1ed99fc43553`](https://github.com/NixOS/nixpkgs/commit/1f745263f7be6ccee109fc2cd68a1ed99fc43553) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f745263f7be6ccee109fc2cd68a1ed99fc43553..pull/455772/head))
Merge: [`ba0d9a6cc5bed3b52872edd5ec49e9bdabd08f14`](https://github.com/NixOS/nixpkgs/commit/ba0d9a6cc5bed3b52872edd5ec49e9bdabd08f14)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18908978209

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- git-cola
- git-cola.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- git-cola
- git-cola.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- git-cola
- git-cola.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- git-cola
- git-cola.dist

---

Error logs: `aarch64-darwin`

git-cola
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
Using versionCheckHook
wrapQtAppsHook qtHostPathHook: qtPluginPrefix is unset. hint: add qt6.qtbase to buildInputs
/nix/store/836xzbg8i9s3hsw0qyyjmsmrwqw7mvhc-wrap-qt6-apps-hook/nix-support/setup-hook: line 27: qtPluginPrefix: parameter null or not set</pre>
