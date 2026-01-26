From: "diorman" <diorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable models-dev for x86_64-darwin
Date: Mon, 26 Jan 2026 22:31:55 +0000
Message-ID: <483749.c3802068052@nixpkgs.nixlore.dev>
In-Reply-To: <483749@nixpkgs.nixlore.dev>
References: <483749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483749#issuecomment-3802068052
X-GitHub-Login: diorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483749`
Commit: [`1bafd08e992c5167a9466050100091f4aa6c3daa`](https://github.com/NixOS/nixpkgs/commit/1bafd08e992c5167a9466050100091f4aa6c3daa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1bafd08e992c5167a9466050100091f4aa6c3daa..pull/483749/head))
Merge: [`0db0b043c3083dfb2dbf7d8ce1cb53a54a961c48`](https://github.com/NixOS/nixpkgs/commit/0db0b043c3083dfb2dbf7d8ce1cb53a54a961c48)

Logs: https://github.com/diorman/nixpkgs-review-gha/actions/runs/21376352820

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- models-dev
- opencode

---

Error logs: `x86_64-darwin`

models-dev
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/sis64ai0av4siygbac9s5740w0vxjipf-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
  https://github.com/oven-sh/bun/releases/download/bun-v1.3.6/bun-darwin-x64-baseline.zip
error: Invalid DNS result order.</pre>

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
