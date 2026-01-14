From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev: 0-unstable-2026-01-11 -> 0-unstable-2026-01-14
Date: Wed, 14 Jan 2026 13:24:20 +0000
Message-ID: <480029.c3749554392@nixpkgs.nixlore.dev>
In-Reply-To: <480029@nixpkgs.nixlore.dev>
References: <480029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480029#issuecomment-3749554392
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480029`
Commit: [`334aeeb48a464fe3ecbdea3350096c3035fe7465`](https://github.com/NixOS/nixpkgs/commit/334aeeb48a464fe3ecbdea3350096c3035fe7465) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/334aeeb48a464fe3ecbdea3350096c3035fe7465..pull/480029/head))
Merge: [`ad6d9f42db957c6e91ae0612704888c16a48a0ff`](https://github.com/NixOS/nixpkgs/commit/ad6d9f42db957c6e91ae0612704888c16a48a0ff)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/20995168681

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- models-dev
- opencode

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- models-dev
- opencode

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
unpacking source archive /nix/store/64dxvhamxp6jdrklksdf81zrcrffcdif-source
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- models-dev
- opencode
