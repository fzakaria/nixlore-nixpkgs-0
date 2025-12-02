From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.3 -> 0.2.4
Date: Tue, 02 Dec 2025 10:32:16 +0000
Message-ID: <467071.c3601339611@nixpkgs.nixlore.dev>
In-Reply-To: <467071@nixpkgs.nixlore.dev>
References: <467071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467071#issuecomment-3601339611
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467071`
Commit: [`260ea03468fe1753d09cdb54513b59328136a51d`](https://github.com/NixOS/nixpkgs/commit/260ea03468fe1753d09cdb54513b59328136a51d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/260ea03468fe1753d09cdb54513b59328136a51d..pull/467071/head))
Merge: [`c6534dd9ac6a1868d312debd8df339adbef02ee3`](https://github.com/NixOS/nixpkgs/commit/c6534dd9ac6a1868d312debd8df339adbef02ee3)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/19854374933

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467071-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7w4h1mmg1s3b57bw7xbyf9zl7ivmcs89-atuin-desktop-0.2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467071-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/41rxzp420qnqaaszjqjjfmkksnasznah-atuin-desktop-0.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- atuin-desktop

---

Error logs: `x86_64-darwin`

atuin-desktop
<pre>   Compiling system-configuration v0.5.1
   Compiling sysinfo v0.30.13
   Compiling hyper-rustls v0.24.2
error: failed to run custom build command for `coreaudio-sys v0.2.17`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-11598-1421065564/source/target/release/build/coreaudio-sys-4f5bc27375b9e8f4/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=COREAUDIO_SDK_PATH
  cargo:rustc-link-lib=framework=AudioUnit
  cargo:rustc-link-lib=framework=CoreAudio
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS

  --- stderr

  thread &#x27;main&#x27; (230181) panicked at /nix/build/nix-11598-1421065564/atuin-desktop-0.2.4-vendor/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- atuin-desktop

---

Error logs: `aarch64-darwin`

atuin-desktop
<pre>   Compiling signal-hook-mio v0.2.4
   Compiling hyper-rustls v0.24.2
   Compiling sysinfo v0.30.13
error: failed to run custom build command for `coreaudio-sys v0.2.17`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-14365-1316914679/source/target/release/build/coreaudio-sys-524620d691018435/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=COREAUDIO_SDK_PATH
  cargo:rustc-link-lib=framework=AudioUnit
  cargo:rustc-link-lib=framework=CoreAudio
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS

  --- stderr

  thread &#x27;main&#x27; (173160) panicked at /nix/build/nix-14365-1316914679/atuin-desktop-0.2.4-vendor/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>
