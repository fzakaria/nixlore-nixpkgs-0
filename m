From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] humility: don't build xtask
Date: Thu, 28 Aug 2025 15:48:46 +0000
Message-ID: <432829.c3234045436@nixpkgs.nixlore.dev>
In-Reply-To: <432829@nixpkgs.nixlore.dev>
References: <432829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432829#issuecomment-3234045436
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432829`
Commit: `4820f1f1b0e0c8481460c4e04de85fa848c00ad2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- humility

---
### `aarch64-linux`

  :x: 1 package failed to build:

- humility

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- humility

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- humility

---

Error logs: `x86_64-linux`

humility
<pre>Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/humility-0-unstable-2025-02-25-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release -p humility
warning: both `/build/source/.cargo/config` and `/build/source/.cargo/config.toml` exist. Using `/build/source/.cargo/config`
warning: both `/build/source/.cargo/config` and `/build/source/.cargo/config.toml` exist. Using `/build/source/.cargo/config`
error: package ID specification `humility` did not match any packages

help: a package with a similar name exists: `humpty`</pre>

---

Error logs: `aarch64-linux`

humility
<pre>Using udevCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/1mylbbjyz4arfxjirpm8pxx99wxy71hk-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/humility-0-unstable-2025-02-25-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 20 --target aarch64-unknown-linux-gnu --offline --profile release -p humility
warning: both `/build/source/.cargo/config` and `/build/source/.cargo/config.toml` exist. Using `/build/source/.cargo/config`
warning: both `/build/source/.cargo/config` and `/build/source/.cargo/config.toml` exist. Using `/build/source/.cargo/config`
error: package ID specification `humility` did not match any packages

help: a package with a similar name exists: `humpty`</pre>

---

Error logs: `x86_64-darwin`

humility
<pre>copying path '/nix/store/2zlnixzx257vb1yi9dsnwzl558ax4zdk-libusb-compat-0.1.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/iih9aw6lcjf2z3w653h8zbgz028s0174-libftdi-0.20' from 'https://cache.nixos.org'...
Running phase: unpackPhase
unpacking source archive /nix/store/1mylbbjyz4arfxjirpm8pxx99wxy71hk-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-0/source/Cargo.lock and /private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-0/humility-0-unstable-2025-02-25-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 2 --target x86_64-apple-darwin --offline --profile release -p humility
warning: both `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-0/source/.cargo/config` and `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-0/source/.cargo/config.toml` exist. Using `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-0/source/.cargo/config`
warning: both `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-0/source/.cargo/config` and `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-0/source/.cargo/config.toml` exist. Using `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-0/source/.cargo/config`
error: package ID specification `humility` did not match any packages

help: a package with a similar name exists: `humpty`</pre>

---

Error logs: `aarch64-darwin`

humility
<pre>copying path '/nix/store/lqd2xf75z1zprn2aafi65nf63qn7qz2i-libftdi-0.20' from 'https://cache.nixos.org'...
Running phase: unpackPhase
unpacking source archive /nix/store/1mylbbjyz4arfxjirpm8pxx99wxy71hk-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-1/source/Cargo.lock and /private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-1/humility-0-unstable-2025-02-25-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 2 --target aarch64-apple-darwin --offline --profile release -p humility
warning: both `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-1/source/.cargo/config` and `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-1/source/.cargo/config.toml` exist. Using `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-1/source/.cargo/config`
warning: both `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-1/source/.cargo/config` and `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-1/source/.cargo/config.toml` exist. Using `/private/tmp/nix-build-humility-0-unstable-2025-02-25.drv-1/source/.cargo/config`
error: package ID specification `humility` did not match any packages

help: a package with a similar name exists: `humpty`</pre>
