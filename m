From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various: don't depend on cargoDeps internal directory naming
Date: Mon, 08 Jun 2026 08:04:26 +0000
Message-ID: <529334.c4646599291@nixpkgs.nixlore.dev>
In-Reply-To: <529334@nixpkgs.nixlore.dev>
References: <529334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529334#issuecomment-4646599291
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529334`
Commit: `763584c28b635944c8a83c63f4afdba3223fecc0`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- deltachat-tauri
- gossip
- handy
- murmure
- oculante

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- deltachat-tauri
- gossip
- handy
- murmure
- oculante

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- gossip

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gossip

---

gossip
<pre>      make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-63043-4183028817/source/target/x86_64-apple-darwin/release/build/sdl2-sys-a17e45f8b38991b7/out/build/CMakeFiles/CMakeScratch/TryCompile-3wZ3o0&#x27;
      make: *** [Makefile:134: cmTC_1320a/fast] Error 2

    CMake will not be able to correctly generate this project.
  Call Stack (most recent call first):
    CMakeLists.txt:6 (project)

  thread &#x27;main&#x27; (8190158) panicked at /nix/var/nix/builds/nix-63043-4183028817/gossip-0.14.0-vendor/source-registry-0/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---

gossip
<pre>      make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-91262-1167669081/source/target/aarch64-apple-darwin/release/build/sdl2-sys-54791e20f58a1f15/out/build/CMakeFiles/CMakeScratch/TryCompile-5zGVyz&#x27;
      make: *** [Makefile:134: cmTC_07793/fast] Error 2

    CMake will not be able to correctly generate this project.
  Call Stack (most recent call first):
    CMakeLists.txt:6 (project)

  thread &#x27;main&#x27; (52877941) panicked at /nix/var/nix/builds/nix-91262-1167669081/gossip-0.14.0-vendor/source-registry-0/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
