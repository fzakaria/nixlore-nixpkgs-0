From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop_notifications: Add Darwin platforms
Date: Wed, 11 Feb 2026 18:37:23 +0000
Message-ID: <478305.c3886223480@nixpkgs.nixlore.dev>
In-Reply-To: <478305@nixpkgs.nixlore.dev>
References: <478305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478305#issuecomment-3886223480
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478305`
Commit: [`11f4e50e2dca0329d28441ff8a86f51fe52c1d59`](https://github.com/NixOS/nixpkgs/commit/11f4e50e2dca0329d28441ff8a86f51fe52c1d59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11f4e50e2dca0329d28441ff8a86f51fe52c1d59..pull/478305/head))
Merge: [`15dd26593be76a1c8f4537d4c8359ad3a96157df`](https://github.com/NixOS/nixpkgs/commit/15dd26593be76a1c8f4537d4c8359ad3a96157df)

Logs: https://github.com/ilkecan/nixpkgs-review-gha/actions/runs/21917821763

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nushell-plugin-desktop_notifications (nushellPlugins.desktop_notifications)

---

Error logs: `x86_64-darwin`

nushell-plugin-desktop_notifications
<pre>   Compiling hashbrown v0.16.1
   Compiling iana-time-zone v0.1.64
   Compiling document-features v0.2.12
   Compiling itertools v0.14.0
   Compiling bit-set v0.8.0
   Compiling alloc-stdlib v0.2.2
   Compiling derive_more v2.1.1
   Compiling castaway v0.2.4
   Compiling signal-hook-mio v0.2.5
   Compiling parking_lot v0.12.5
error: failed to run custom build command for `libproc v0.14.11`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-5037-2446186825/source/target/release/build/libproc-6b547860b7a5873d/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; (47739) panicked at /nix/build/nix-5037-2446186825/nu_plugin_desktop_notifications-0.110.0-vendor/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nushell-plugin-desktop_notifications (nushellPlugins.desktop_notifications)

---

Error logs: `aarch64-darwin`

nushell-plugin-desktop_notifications
<pre>   Compiling hashbrown v0.16.1
   Compiling document-features v0.2.12
   Compiling iana-time-zone v0.1.64
   Compiling alloc-stdlib v0.2.2
   Compiling bit-set v0.8.0
   Compiling dirs-sys v0.5.0
   Compiling itertools v0.14.0
   Compiling signal-hook-mio v0.2.5
   Compiling castaway v0.2.4
   Compiling derive_more v2.1.1
error: failed to run custom build command for `libproc v0.14.11`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-3738-4225938428/source/target/release/build/libproc-248e248406666bd1/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; (33916) panicked at /nix/build/nix-3738-4225938428/nu_plugin_desktop_notifications-0.110.0-vendor/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
