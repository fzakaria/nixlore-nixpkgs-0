From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tyrolienne: 1.1.0 -> 1.2.0, add darwin support
Date: Thu, 08 Jan 2026 01:26:19 +0000
Message-ID: <477888.c3721513785@nixpkgs.nixlore.dev>
In-Reply-To: <477888@nixpkgs.nixlore.dev>
References: <477888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477888#issuecomment-3721513785
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477888`
Commit: [`2324df94af53a1042533bd06139dc8ece1f8d29d`](https://github.com/NixOS/nixpkgs/commit/2324df94af53a1042533bd06139dc8ece1f8d29d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2324df94af53a1042533bd06139dc8ece1f8d29d..pull/477888/head))
Merge: [`a084691790cfcb04ccb16a1a33cb216c4050670e`](https://github.com/NixOS/nixpkgs/commit/a084691790cfcb04ccb16a1a33cb216c4050670e)

Logs: https://github.com/uku3lig/nixpkgs-review-gha/actions/runs/20798607199

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tyrolienne

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tyrolienne

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tyrolienne

---

Error logs: `x86_64-darwin`

tyrolienne
<pre>    |                            ^ help: if this is intentional, prefix it with an underscore: `_e`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: `tyrolienne` (bin &quot;tyrolienne&quot;) generated 1 warning
    Finished `release` profile [optimized] target(s) in 6m 43s
Finished cargoBuildHook
buildPhase completed in 6 minutes 45 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
    Bundling tyrolienne.app
error: Failed to copy binary from &quot;/nix/build/nix-13934-2034021378/source/target/release/tyrolienne&quot;
  Caused by: &quot;/nix/build/nix-13934-2034021378/source/target/release/tyrolienne&quot; does not exist
&lt;disabled&gt;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tyrolienne

---

Error logs: `aarch64-darwin`

tyrolienne
<pre>    |                            ^ help: if this is intentional, prefix it with an underscore: `_e`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: `tyrolienne` (bin &quot;tyrolienne&quot;) generated 1 warning
    Finished `release` profile [optimized] target(s) in 2m 36s
Finished cargoBuildHook
buildPhase completed in 2 minutes 36 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
    Bundling(B tyrolienne.app
error:(B Failed to copy binary from &quot;/nix/build/nix-6025-1728248256/source/target/release/tyrolienne&quot;
(B  Caused by: &quot;/nix/build/nix-6025-1728248256/source/target/release/tyrolienne&quot; does not exist
&lt;disabled&gt;</pre>
