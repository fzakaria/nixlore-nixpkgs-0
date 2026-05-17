From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant-desktop: init at 0.3.6
Date: Sun, 17 May 2026 22:51:19 +0000
Message-ID: <514870.c4472755853@nixpkgs.nixlore.dev>
In-Reply-To: <514870@nixpkgs.nixlore.dev>
References: <514870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514870#issuecomment-4472755853
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514870`
Commit: [`909218a564bf4bb4d7c05059ba7858148bd6b8ba`](https://github.com/NixOS/nixpkgs/commit/909218a564bf4bb4d7c05059ba7858148bd6b8ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/909218a564bf4bb4d7c05059ba7858148bd6b8ba..pull/514870/head))
Merge: [`4b55378285cab7f706bc04b3087642b5a1b7144b`](https://github.com/NixOS/nixpkgs/commit/4b55378285cab7f706bc04b3087642b5a1b7144b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26004691604

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- music-assistant-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- music-assistant-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- music-assistant-desktop

---

Error logs: `aarch64-darwin`

music-assistant-desktop
<pre>error: failed to run custom build command for `coreaudio-sys v0.2.17`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-42040-777045530/source/target/release/build/coreaudio-sys-4d81167c5b87f588/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=COREAUDIO_SDK_PATH
  cargo:rustc-link-lib=framework=AudioUnit
  cargo:rustc-link-lib=framework=AudioToolbox
  cargo:rustc-link-lib=framework=CoreAudio
  cargo:rustc-link-lib=framework=OpenAL
  cargo:rustc-link-lib=framework=CoreMIDI
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS

  --- stderr

  thread &#x27;main&#x27; (155273) panicked at /nix/build/nix-42040-777045530/music-assistant-desktop-0.3.6-vendor/source-registry-0/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>
