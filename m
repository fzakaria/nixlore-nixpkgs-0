From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: move back to a compiled build
Date: Tue, 13 Jan 2026 10:29:23 +0000
Message-ID: <479617.c3743543285@nixpkgs.nixlore.dev>
In-Reply-To: <479617@nixpkgs.nixlore.dev>
References: <479617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479617#issuecomment-3743543285
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479617`
Commit: [`31a8b2cd8248d4f05a6452eb8e4e6cda9782bf35`](https://github.com/NixOS/nixpkgs/commit/31a8b2cd8248d4f05a6452eb8e4e6cda9782bf35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31a8b2cd8248d4f05a6452eb8e4e6cda9782bf35..pull/479617/head))
Merge: [`ffa3909eedf19f2e0b0778eb316866ca57f7ded4`](https://github.com/NixOS/nixpkgs/commit/ffa3909eedf19f2e0b0778eb316866ca57f7ded4)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/20950882011

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opencode

  :white_check_mark: 8 packages built:

- bun
- duplicati
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- surrealist
- windmill

---
### `aarch64-linux`

  :x: 1 package failed to build:

- opencode

  :white_check_mark: 8 packages built:

- bun
- duplicati
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- surrealist
- windmill

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- models-dev
- opencode

  :white_check_mark: 4 packages built:

- duplicati
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card

---

Error logs: `x86_64-darwin`

models-dev
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/0m9v1s7b6dlsp91xqzbsfg1j3zf2bjx5-source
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

  :x: 1 package failed to build:

- opencode

  :white_check_mark: 6 packages built:

- bun
- duplicati
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
