From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.9.5 -> 0.9.6
Date: Mon, 23 Mar 2026 01:17:09 +0000
Message-ID: <500582.c4107424950@nixpkgs.nixlore.dev>
In-Reply-To: <500582@nixpkgs.nixlore.dev>
References: <500582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500582#issuecomment-4107424950
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500582`
Commit: [`3ddaeacb09fdfe9070004affe40efbd95d97b27d`](https://github.com/NixOS/nixpkgs/commit/3ddaeacb09fdfe9070004affe40efbd95d97b27d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ddaeacb09fdfe9070004affe40efbd95d97b27d..pull/500582/head))
Merge: [`8debb246c676c5edeed30c50cbc3a1e82c61b213`](https://github.com/NixOS/nixpkgs/commit/8debb246c676c5edeed30c50cbc3a1e82c61b213)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23417095824

---
### `x86_64-linux`

  :x: 1 package failed to build:

- clash-rs

---

Error logs: `x86_64-linux`

clash-rs
<pre>source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/clash-rs-0.9.6-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release --features=plus
error: no matching package named `smoltcp` found
location searched: directory source `/build/clash-rs-0.9.6-vendor/source-registry-0` (which is replacing registry `crates-io`)
required by package `watfaq-netstack v0.1.0 (/build/source/clash-netstack)`
As a reminder, you&#x27;re using offline mode (--offline) which can sometimes cause surprising resolution failures, if this error is too confusing you may wish to retry without `--offline`.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- clash-rs

---

Error logs: `aarch64-linux`

clash-rs
<pre>source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/clash-rs-0.9.6-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target aarch64-unknown-linux-gnu --offline --profile release --features=plus
error: no matching package named `smoltcp` found
location searched: directory source `/build/clash-rs-0.9.6-vendor/source-registry-0` (which is replacing registry `crates-io`)
required by package `watfaq-netstack v0.1.0 (/build/source/clash-netstack)`
As a reminder, you&#x27;re using offline mode (--offline) which can sometimes cause surprising resolution failures, if this error is too confusing you may wish to retry without `--offline`.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- clash-rs

---

Error logs: `x86_64-darwin`

clash-rs
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/71sjhpmjvkgfq9xn97rnhn4y1zgnnssi-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-4838-2185903675/source/Cargo.lock and /nix/build/nix-4838-2185903675/clash-rs-0.9.6-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target x86_64-apple-darwin --offline --profile release --features=plus
error: no matching package named `smoltcp` found
location searched: directory source `/nix/build/nix-4838-2185903675/clash-rs-0.9.6-vendor/source-registry-0` (which is replacing registry `crates-io`)
required by package `watfaq-netstack v0.1.0 (/nix/build/nix-4838-2185903675/source/clash-netstack)`
As a reminder, you&#x27;re using offline mode (--offline) which can sometimes cause surprising resolution failures, if this error is too confusing you may wish to retry without `--offline`.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- clash-rs

---

Error logs: `aarch64-darwin`

clash-rs
<pre>source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/build/nix-3390-3359289782/source/Cargo.lock and /nix/build/nix-3390-3359289782/clash-rs-0.9.6-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 3 --target aarch64-apple-darwin --offline --profile release --features=plus
error: no matching package named `smoltcp` found
location searched: directory source `/nix/build/nix-3390-3359289782/clash-rs-0.9.6-vendor/source-registry-0` (which is replacing registry `crates-io`)
required by package `watfaq-netstack v0.1.0 (/nix/build/nix-3390-3359289782/source/clash-netstack)`
As a reminder, you&#x27;re using offline mode (--offline) which can sometimes cause surprising resolution failures, if this error is too confusing you may wish to retry without `--offline`.</pre>
