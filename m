From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gossip: fix vendored SDL2 build with current toolchain
Date: Wed, 20 May 2026 16:07:20 +0000
Message-ID: <522283.c4500304960@nixpkgs.nixlore.dev>
In-Reply-To: <522283@nixpkgs.nixlore.dev>
References: <522283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522283#issuecomment-4500304960
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522283`
Commit: [`83e3af5961c26e2ce3ca42b50b21c512880ed65e`](https://github.com/NixOS/nixpkgs/commit/83e3af5961c26e2ce3ca42b50b21c512880ed65e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83e3af5961c26e2ce3ca42b50b21c512880ed65e..pull/522283/head))
Merge: [`9aa76674f4952d3bf5fa4af5bd91c0ddf9fe08b3`](https://github.com/NixOS/nixpkgs/commit/9aa76674f4952d3bf5fa4af5bd91c0ddf9fe08b3)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26173661196

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gossip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gossip

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gossip

---

Error logs: `x86_64-darwin`

gossip
<pre>      make[1]: Leaving directory &#x27;/nix/build/nix-5394-295419007/source/target/x86_64-apple-darwin/release/build/sdl2-sys-a17e45f8b38991b7/out/build/CMakeFiles/CMakeScratch/TryCompile-17ZFSQ&#x27;
      make: *** [Makefile:134: cmTC_84f52/fast] Error 2

    CMake will not be able to correctly generate this project.
  Call Stack (most recent call first):
    CMakeLists.txt:6 (project)

  thread &#x27;main&#x27; (50057) panicked at /nix/build/nix-5394-295419007/gossip-0.14.0-vendor/source-registry-0/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gossip

---

Error logs: `aarch64-darwin`

gossip
<pre>      make[1]: Leaving directory &#x27;/nix/build/nix-7995-2365050731/source/target/aarch64-apple-darwin/release/build/sdl2-sys-54791e20f58a1f15/out/build/CMakeFiles/CMakeScratch/TryCompile-6I3Vkn&#x27;
      make: *** [Makefile:134: cmTC_18d5d/fast] Error 2

    CMake will not be able to correctly generate this project.
  Call Stack (most recent call first):
    CMakeLists.txt:6 (project)

  thread &#x27;main&#x27; (43274) panicked at /nix/build/nix-7995-2365050731/gossip-0.14.0-vendor/source-registry-0/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
