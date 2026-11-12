From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modrinth-app-unwrapped: fix build; turbo-unwrapped: 2.11.7 -> 2.11.10
Date: Thu, 12 Nov 2026 16:32:48 +0000
Message-ID: <584442.c6829546330@nixpkgs.nixlore.dev>
In-Reply-To: <584442@nixpkgs.nixlore.dev>
References: <584442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584442#issuecomment-6829546330
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584442`
Commit: `af413ca247c7f28bc042ce6d45e8fbcbec002927`

---
### `x86_64-linux`

  ✅ 6 packages built:

- modrinth-app
- modrinth-app-unwrapped
- perses
- turbo
- turbo-unwrapped
- gitbutler

---
### `aarch64-linux`

  ✅ 4 packages built:

- perses
- turbo
- turbo-unwrapped
- gitbutler

---
### `aarch64-darwin`

  ❌ 6 packages failed to build:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- perses
- turbo
- turbo-unwrapped

---

turbo-unwrapped
<pre>  |  +- run /bin/ln transitive failure
  |     +- install generated to libghostty-vt.0.1.0.dylib transitive failure
  |        +- link libghostty-vt with Apple ld (libghostty-vt.0.1.0.dylib) transitive failure
  |           +- libsystem override transitive failure
  |              +- libtool ghostty-vt (libghostty-vt-fat.a) transitive failure
  |                 +- ranlib ghostty-vt #0 (0-libghostty-vt-fat.a) failure
  |                 +- ranlib ghostty-vt #1 (1-libghostty-vt-fat.a) failure
  |                 +- ranlib ghostty-vt #2 (2-libghostty-vt-fat.a) failure
  +- install generated to libghostty-vt.a transitive failure
     +- libsystem override transitive failure
        +- libtool ghostty-vt (libghostty-vt-fat.a) transitive failure
           +- ranlib ghostty-vt #0 (0-libghostty-vt-fat.a) failure
           +- ranlib ghostty-vt #1 (1-libghostty-vt-fat.a) failure
           +- ranlib ghostty-vt #2 (2-libghostty-vt-fat.a) failure

  thread &#x27;main&#x27; (24681513) panicked at crates/libghostty-vt-sys/build.rs:558:5:
  zig build failed with status exit status: 1
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
