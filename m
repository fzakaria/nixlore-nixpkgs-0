From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restate: 1.4.4 -> 1.5.1
Date: Wed, 01 Oct 2025 19:25:27 +0000
Message-ID: <447772.c3357826841@nixpkgs.nixlore.dev>
In-Reply-To: <447772@nixpkgs.nixlore.dev>
References: <447772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447772#issuecomment-3357826841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447772`
Commit: [`cf657ab9c5c1f8eb22d0805fb5a331218a87c90e`](https://github.com/NixOS/nixpkgs/commit/cf657ab9c5c1f8eb22d0805fb5a331218a87c90e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf657ab9c5c1f8eb22d0805fb5a331218a87c90e..pull/447772/head))
Merge: [`01c0c4e01792c0d25e473ee48965e22dcd166e82`](https://github.com/NixOS/nixpkgs/commit/01c0c4e01792c0d25e473ee48965e22dcd166e82)

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/18169713799

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- restate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- restate

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- restate

---

Error logs: `x86_64-darwin`

restate
<pre>   Compiling bitflags v2.9.1
   Compiling tokio v1.47.1
   Compiling indexmap v2.10.0
error: The `tokio_taskdump` feature is only currently supported on linux, on `aarch64`, `x86` and `x86_64`.
   --&gt; /nix/build/nix-6080-2257277648/restate-1.5.1-vendor/tokio-1.47.1/src/lib.rs:488:1
    |
488 | / compile_error!(
489 | |     &quot;The `tokio_taskdump` feature is only currently supported on \
490 | | linux, on `aarch64`, `x86` and `x86_64`.&quot;
491 | | );
    | |_^

   Compiling synstructure v0.13.1
   Compiling rustc_version v0.4.1
   Compiling zerofrom-derive v0.1.5
   Compiling rand_core v0.6.4
   Compiling rand_chacha v0.3.1
   Compiling rand v0.8.5
error: could not compile `tokio` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- restate

---

Error logs: `aarch64-darwin`

restate
<pre>   Compiling rustc_version v0.4.1
   Compiling bitflags v2.9.1
   Compiling zerofrom-derive v0.1.5
   Compiling rand_core v0.6.4
   Compiling tokio v1.47.1
error: The `tokio_taskdump` feature is only currently supported on linux, on `aarch64`, `x86` and `x86_64`.
   --&gt; /nix/build/nix-5025-3442025498/restate-1.5.1-vendor/tokio-1.47.1/src/lib.rs:488:1
    |
488 | / compile_error!(
489 | |     &quot;The `tokio_taskdump` feature is only currently supported on \
490 | | linux, on `aarch64`, `x86` and `x86_64`.&quot;
491 | | );
    | |_^

   Compiling rand_chacha v0.3.1
   Compiling rand v0.8.5
   Compiling yoke-derive v0.7.5
   Compiling siphasher v1.0.1
error: could not compile `tokio` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
