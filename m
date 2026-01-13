From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.5 -> 1.3.6
Date: Tue, 13 Jan 2026 10:00:27 +0000
Message-ID: <479613.c3743383140@nixpkgs.nixlore.dev>
In-Reply-To: <479613@nixpkgs.nixlore.dev>
References: <479613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479613#issuecomment-3743383140
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479613`
Commit: [`b8cac154639eb16ffbdf30bf048199ad0bb14bc5`](https://github.com/NixOS/nixpkgs/commit/b8cac154639eb16ffbdf30bf048199ad0bb14bc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8cac154639eb16ffbdf30bf048199ad0bb14bc5..pull/479613/head))
Merge: [`df77d48b4030161b869d688fafc1110be2b5383c`](https://github.com/NixOS/nixpkgs/commit/df77d48b4030161b869d688fafc1110be2b5383c)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/20950043186

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- bun
- duplicati
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- surrealist
- windmill

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- bun
- duplicati
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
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

  :white_check_mark: 7 packages built:

- bun
- duplicati
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
