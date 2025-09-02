From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunsetr: 0.7.1 -> 0.8.0
Date: Tue, 02 Sep 2025 11:36:36 +0000
Message-ID: <439320.c3244951498@nixpkgs.nixlore.dev>
In-Reply-To: <439320@nixpkgs.nixlore.dev>
References: <439320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439320#issuecomment-3244951498
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439320`
Commit: [`c6c3b2e3ff7f98f1f4a91aca442aee89af6db537`](https://github.com/NixOS/nixpkgs/commit/c6c3b2e3ff7f98f1f4a91aca442aee89af6db537) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6c3b2e3ff7f98f1f4a91aca442aee89af6db537..pull/439320/head))
Merge: [`50c57bd87971b7ad92577d726f3d867e6e542658`](https://github.com/NixOS/nixpkgs/commit/50c57bd87971b7ad92577d726f3d867e6e542658)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17401894487

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sunsetr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sunsetr

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sunsetr

---

Error logs: `x86_64-darwin`

sunsetr
<pre>error[E0432]: unresolved import `termios::os::linux`
  --&gt; src/utils.rs:23:43
   |
23 | use termios::{ECHO, TCSANOW, Termios, os::linux::ECHOCTL, tcsetattr};
   |                                           ^^^^^ could not find `linux` in `os`
   |
note: found an item that was configured out
  --&gt; /nix/build/nix-build-sunsetr-0.8.0.drv-7883-1080780097/sunsetr-0.8.0-vendor/termios-0.3.3/src/os/mod.rs:13:37
   |
13 | #[cfg(target_os = &quot;linux&quot;)] pub mod linux;
   |                                     ^^^^^
note: the item is gated behind the `linux` feature
  --&gt; /nix/build/nix-build-sunsetr-0.8.0.drv-7883-1080780097/sunsetr-0.8.0-vendor/termios-0.3.3/src/os/mod.rs:13:7
   |
13 | #[cfg(target_os = &quot;linux&quot;)] pub mod linux;
   |       ^^^^^^^^^^^^^^^^^^^

For more information about this error, try `rustc --explain E0432`.
error: could not compile `sunsetr` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- sunsetr

---

Error logs: `aarch64-darwin`

sunsetr
<pre>error[E0432]: unresolved import `termios::os::linux`
  --&gt; src/utils.rs:23:43
   |
23 | use termios::{ECHO, TCSANOW, Termios, os::linux::ECHOCTL, tcsetattr};
   |                                           ^^^^^ could not find `linux` in `os`
   |
note: found an item that was configured out
  --&gt; /nix/build/nix-build-sunsetr-0.8.0.drv-5743-712972234/sunsetr-0.8.0-vendor/termios-0.3.3/src/os/mod.rs:13:37
   |
13 | #[cfg(target_os = &quot;linux&quot;)] pub mod linux;
   |                                     ^^^^^
note: the item is gated behind the `linux` feature
  --&gt; /nix/build/nix-build-sunsetr-0.8.0.drv-5743-712972234/sunsetr-0.8.0-vendor/termios-0.3.3/src/os/mod.rs:13:7
   |
13 | #[cfg(target_os = &quot;linux&quot;)] pub mod linux;
   |       ^^^^^^^^^^^^^^^^^^^

For more information about this error, try `rustc --explain E0432`.
error: could not compile `sunsetr` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
