From: "diorman" <diorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable models-dev for x86_64-darwin
Date: Mon, 26 Jan 2026 07:49:50 +0000
Message-ID: <483749.c3798279268@nixpkgs.nixlore.dev>
In-Reply-To: <483749@nixpkgs.nixlore.dev>
References: <483749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483749#issuecomment-3798279268
X-GitHub-Login: diorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483749`
Commit: [`ca61a123629b3b0366728ca4ffa4e9dad6d9e7c6`](https://github.com/NixOS/nixpkgs/commit/ca61a123629b3b0366728ca4ffa4e9dad6d9e7c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca61a123629b3b0366728ca4ffa4e9dad6d9e7c6..pull/483749/head))
Merge: [`c2f0d228d26353cd82764685a44ebd7187880a63`](https://github.com/NixOS/nixpkgs/commit/c2f0d228d26353cd82764685a44ebd7187880a63)

Logs: https://github.com/diorman/nixpkgs-review-gha/actions/runs/21349944232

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
