From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 18.18.1 -> 18.18.5
Date: Mon, 09 Nov 2026 22:39:38 +0000
Message-ID: <585738.c6753387076@nixpkgs.nixlore.dev>
In-Reply-To: <585738@nixpkgs.nixlore.dev>
References: <585738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585738#issuecomment-6753387076
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585738`
Commit: `6518c552d22111d33c73528a767ca23e7638c1b5`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- omp

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- omp

---

omp
<pre>   Compiling ashpd v0.11.1
   Compiling pi-edit v18.18.5 (/build/source/crates/pi-edit)
   Compiling pi-vcs v18.18.5 (/build/source/crates/pi-vcs)
   Compiling pi-predict v18.18.5 (/build/source/crates/pi-predict)
   Compiling reis v0.5.0
   Compiling xkeysym v0.2.1
   Compiling arboard v3.6.1
   Compiling napi-derive v3.6.12
   Compiling pdf-inspector v1.25.0
error[E0015]: cannot call non-const method `VecDeque::&lt;vm::proc::Run&gt;::is_empty` in constant functions
   --&gt; crates/pi-shell/src/bash/vm/proc.rs:764:14
    |
764 |         !self.runs.is_empty() || !self.frames.is_empty()
    |                    ^^^^^^^^^^
    |
    = note: calls in constant functions are limited to constant functions, tuple structs and tuple variants

For more information about this error, try `rustc --explain E0015`.
error: could not compile `pi-shell` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

omp
<pre>   Compiling fontdue v0.9.4
   Compiling pi-edit v18.18.5 (/nix/var/nix/builds/nix-63754-3392142284/source/crates/pi-edit)
   Compiling pi-vcs v18.18.5 (/nix/var/nix/builds/nix-63754-3392142284/source/crates/pi-vcs)
   Compiling pi-voice v18.18.5 (/nix/var/nix/builds/nix-63754-3392142284/source/crates/pi-voice)
   Compiling napi-derive v3.6.12
warning: pi-natives@18.18.5: no Swift 6.4+ toolchain with the macOS 27 SDK; Apple Foundation Models support is stubbed out
   Compiling pi-predict v18.18.5 (/nix/var/nix/builds/nix-63754-3392142284/source/crates/pi-predict)
   Compiling arboard v3.6.1
   Compiling pdf-inspector v1.25.0
error[E0015]: cannot call non-const method `VecDeque::&lt;vm::proc::Run&gt;::is_empty` in constant functions
   --&gt; crates/pi-shell/src/bash/vm/proc.rs:764:14
    |
764 |         !self.runs.is_empty() || !self.frames.is_empty()
    |                    ^^^^^^^^^^
    |
    = note: calls in constant functions are limited to constant functions, tuple structs and tuple variants

For more information about this error, try `rustc --explain E0015`.
error: could not compile `pi-shell` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
