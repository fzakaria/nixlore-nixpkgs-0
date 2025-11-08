From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.1 -> 1.3.2
Date: Sat, 08 Nov 2025 12:55:37 +0000
Message-ID: <459724.c3506523103@nixpkgs.nixlore.dev>
In-Reply-To: <459724@nixpkgs.nixlore.dev>
References: <459724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459724#issuecomment-3506523103
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459724`
Commit: [`5c3e75c4eebdbf3d8e6928c55a79f1e988d02273`](https://github.com/NixOS/nixpkgs/commit/5c3e75c4eebdbf3d8e6928c55a79f1e988d02273) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c3e75c4eebdbf3d8e6928c55a79f1e988d02273..pull/459724/head))
Merge: [`fc5f2166cbbc16ddc84d77c804ab6cd129c69186`](https://github.com/NixOS/nixpkgs/commit/fc5f2166cbbc16ddc84d77c804ab6cd129c69186)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/19192642013

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opencode

  :white_check_mark: 6 packages built:

- bun
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- windmill

---

Error logs: `x86_64-linux`

opencode
<pre>patching file packages/opencode/src/provider/models-macro.ts
applying patch /nix/store/r5lkqc23hjhxjnlgngi1lcv79p7nkm79-skip-npm-pack.patch
patching file packages/opencode/script/build.ts
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
 8 | if (!expectedBunVersion) {
 9 |   throw new Error(&quot;packageManager field not found in root package.json&quot;)
10 | }
11 |
12 | if (process.versions.bun !== expectedBunVersion) {
13 |   throw new Error(
                 ^
error: This script requires bun@1.3.1, but you are using bun@1.3.2
      at /build/source/packages/script/src/index.ts:13:13

Bun v1.3.2 (Linux x64)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- opencode

  :white_check_mark: 6 packages built:

- bun
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- windmill

---

Error logs: `aarch64-linux`

opencode
<pre>patching file packages/opencode/src/provider/models-macro.ts
applying patch /nix/store/r5lkqc23hjhxjnlgngi1lcv79p7nkm79-skip-npm-pack.patch
patching file packages/opencode/script/build.ts
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
 8 | if (!expectedBunVersion) {
 9 |   throw new Error(&quot;packageManager field not found in root package.json&quot;)
10 | }
11 |
12 | if (process.versions.bun !== expectedBunVersion) {
13 |   throw new Error(
                 ^
error: This script requires bun@1.3.1, but you are using bun@1.3.2
      at /build/source/packages/script/src/index.ts:13:13

Bun v1.3.2 (Linux arm64)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opencode

  :white_check_mark: 4 packages built:

- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev

---

Error logs: `x86_64-darwin`

opencode
<pre>patching file packages/opencode/src/provider/models-macro.ts
applying patch /nix/store/r5lkqc23hjhxjnlgngi1lcv79p7nkm79-skip-npm-pack.patch
patching file packages/opencode/script/build.ts
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
  https://github.com/oven-sh/bun/releases/download/bun-v1.3.2/bun-darwin-x64-baseline.zip
 8 | if (!expectedBunVersion) {
 9 |   throw new Error(&quot;packageManager field not found in root package.json&quot;)
10 | }
11 |
12 | if (process.versions.bun !== expectedBunVersion) {
13 |   throw new Error(
                 ^
error: This script requires bun@1.3.1, but you are using bun@1.3.2
      at /nix/build/nix-43022-1981382082/source/packages/script/src/index.ts:13:13

Bun v1.3.2 (macOS x64)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opencode

  :white_check_mark: 5 packages built:

- bun
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev

---

Error logs: `aarch64-darwin`

opencode
<pre>patching file packages/opencode/src/provider/models-macro.ts
applying patch /nix/store/r5lkqc23hjhxjnlgngi1lcv79p7nkm79-skip-npm-pack.patch
patching file packages/opencode/script/build.ts
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
 8 | if (!expectedBunVersion) {
 9 |   throw new Error(&quot;packageManager field not found in root package.json&quot;)
10 | }
11 |
12 | if (process.versions.bun !== expectedBunVersion) {
13 |   throw new Error(
                 ^
error: This script requires bun@1.3.1, but you are using bun@1.3.2
      at /nix/build/nix-13132-2977086446/source/packages/script/src/index.ts:13:13

Bun v1.3.2 (macOS arm64)</pre>
