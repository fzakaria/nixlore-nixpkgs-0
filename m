From: "diorman" <diorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable models-dev for x86_64-darwin
Date: Mon, 26 Jan 2026 06:15:54 +0000
Message-ID: <483749.c3798039711@nixpkgs.nixlore.dev>
In-Reply-To: <483749@nixpkgs.nixlore.dev>
References: <483749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483749#issuecomment-3798039711
X-GitHub-Login: diorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483749`
Commit: [`4707045d3e2e3ce21474e663bb94ad4621947ef9`](https://github.com/NixOS/nixpkgs/commit/4707045d3e2e3ce21474e663bb94ad4621947ef9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4707045d3e2e3ce21474e663bb94ad4621947ef9..pull/483749/head))
Merge: [`241ef2ace0c340d07f69fc13f05523725431055c`](https://github.com/NixOS/nixpkgs/commit/241ef2ace0c340d07f69fc13f05523725431055c)

Logs: https://github.com/diorman/nixpkgs-review-gha/actions/runs/21348031933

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
