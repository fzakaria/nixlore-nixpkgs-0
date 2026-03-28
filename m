From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holo-cli: 0.5.0-unstable-2025-09-22 -> 0.5.0-unstable-2026-03-15
Date: Sat, 28 Mar 2026 16:59:55 +0000
Message-ID: <504411.c4148425257@nixpkgs.nixlore.dev>
In-Reply-To: <504411@nixpkgs.nixlore.dev>
References: <504411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504411#issuecomment-4148425257
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504411`
Commit: [`bab2dfac8adc02b85bcf08a700661661a6209dcb`](https://github.com/NixOS/nixpkgs/commit/bab2dfac8adc02b85bcf08a700661661a6209dcb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bab2dfac8adc02b85bcf08a700661661a6209dcb..pull/504411/head))
Merge: [`8adac03573224ff608787f2c42d1e74e60b519ca`](https://github.com/NixOS/nixpkgs/commit/8adac03573224ff608787f2c42d1e74e60b519ca)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/23689809502

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- holo-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- holo-cli

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- holo-cli

---

Error logs: `x86_64-darwin`

holo-cli
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/67hv4xz97f4sihhvr3fv5b5j8wghkdqv-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/4nqyh71anifpb9bgsyrjshr1q5bjywdi-0001-update-cargo-lock-file.patch
patching file Cargo.lock
/nix/store/23cyzw7nqwbs94yg3m0jkimhknwgblgr-stdenv-darwin/setup: line 267: pushd: no other directory</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- holo-cli

---

Error logs: `aarch64-darwin`

holo-cli
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/67hv4xz97f4sihhvr3fv5b5j8wghkdqv-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/4nqyh71anifpb9bgsyrjshr1q5bjywdi-0001-update-cargo-lock-file.patch
patching file Cargo.lock
/nix/store/4c9ajc7qmxd8kaanj1c9v0fbi60bn805-stdenv-darwin/setup: line 267: pushd: no other directory</pre>
