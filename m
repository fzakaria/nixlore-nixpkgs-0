From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] treewide: prepare Rust packages for structuredAttrs by fixing checkFlags
Date: Fri, 23 Jan 2026 14:02:43 +0000
Message-ID: <472429.c3790385527@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429#issuecomment-3790385527
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472429`
Commit: `9132cc89e4ae11a489557c65783609781307360c`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- blightmud
- blightmud-tts
- cargo-geiger

  :white_check_mark: 22 packages built:

- cargo-bisect-rustc
- cargo-deadlinks
- cargo-sweep
- cargo-valgrind
- ego
- flip-link
- gitlab-clippy
- grcov
- hullcaster
- karlender
- lighthouse
- mdbook-pandoc
- mdcat
- nixseparatedebuginfod2
- phira
- phira-free
- phira-unwrapped
- prmt
- roc
- sheldon
- sourcepawn-studio
- xwin

---

Error logs: `x86_64-linux`

blightmud
<pre>  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0

  --- stderr

  error occurred: Command &quot;/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;-I&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-7f3523587b80c9fb/out&quot; &quot;-I&quot; &quot;oniguruma/src&quot; &quot;-DHAVE_UNISTD_H=1&quot; &quot;-DHAVE_SYS_TYPES_H=1&quot; &quot;-DHAVE_SYS_TIME_H=1&quot; &quot;-o&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-7f3523587b80c9fb/out/c77b18e714869709-st.o&quot; &quot;-c&quot; &quot;oniguruma/src/st.c&quot; with args cc did not execute successfully (status code exit status: 1).

warning: build failed, waiting for other jobs to finish...</pre>

cargo-geiger
<pre>   Compiling backtrace v0.3.74
   Compiling better-panic v0.3.0
   Compiling rstest v0.18.2
   Compiling cargo-geiger v0.13.0 (/build/source/cargo-geiger)
   Compiling geiger v0.5.0 (/build/source/geiger)
error: unused import: `std::env`
  --&gt; cargo-geiger/tests/integration_tests.rs:11:5
   |
11 | use std::env;
   |     ^^^^^^^^
   |
note: the lint level is defined here
  --&gt; cargo-geiger/tests/integration_tests.rs:2:11
   |
 2 | #![forbid(warnings)]
   |           ^^^^^^^^
   = note: `#[forbid(unused_imports)]` implied by `#[forbid(warnings)]`

error: could not compile `cargo-geiger` (test &quot;integration_tests&quot;) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
