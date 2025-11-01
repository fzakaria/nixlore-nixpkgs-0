From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] powershell: 7.5.1 -> 7.5.4
Date: Sat, 01 Nov 2025 18:38:05 +0000
Message-ID: <457580.c3476661649@nixpkgs.nixlore.dev>
In-Reply-To: <457580@nixpkgs.nixlore.dev>
References: <457580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457580#issuecomment-3476661649
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457580`
Commit: [`6c2801b4e8db3aee7cde1173bef3ab2a59e19590`](https://github.com/NixOS/nixpkgs/commit/6c2801b4e8db3aee7cde1173bef3ab2a59e19590) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c2801b4e8db3aee7cde1173bef3ab2a59e19590..pull/457580/head))
Merge: [`938c099831fecfc9489705927561168081dd8d69`](https://github.com/NixOS/nixpkgs/commit/938c099831fecfc9489705927561168081dd8d69)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19000916357

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- atomic-operator
- atomic-operator.dist
- ilspycmd
- knowsmore
- knowsmore.dist
- netexec
- netexec.dist
- powershell
- powershell-editor-services
- python312Packages.psrpcore
- python312Packages.psrpcore.dist
- python312Packages.pypsrp
- python312Packages.pypsrp.dist
- python313Packages.psrpcore
- python313Packages.psrpcore.dist
- python313Packages.pypsrp
- python313Packages.pypsrp.dist
- windmill

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- atomic-operator
- atomic-operator.dist
- ilspycmd
- knowsmore
- knowsmore.dist
- netexec
- netexec.dist
- powershell
- powershell-editor-services
- python312Packages.psrpcore
- python312Packages.psrpcore.dist
- python312Packages.pypsrp
- python312Packages.pypsrp.dist
- python313Packages.psrpcore
- python313Packages.psrpcore.dist
- python313Packages.pypsrp
- python313Packages.pypsrp.dist
- windmill

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ilspycmd
- powershell-editor-services

  :white_check_mark: 1 package built:

- powershell

---

Error logs: `x86_64-darwin`

powershell-editor-services
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9pq7by8b8a82f4br79i0asynls5i3a7b-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ilspycmd

  :white_check_mark: 2 packages built:

- powershell
- powershell-editor-services
