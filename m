From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch-rs: init at 0.1.7
Date: Tue, 28 Jul 2026 14:18:53 +0000
Message-ID: <426063.c5105336368@nixpkgs.nixlore.dev>
In-Reply-To: <426063@nixpkgs.nixlore.dev>
References: <426063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426063#issuecomment-5105336368
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426063`
Commit: `7eb695c6096fda2cc4744007c19106f3372d3919`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fastfetch-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fastfetch-rs

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- fastfetch-rs

---

fastfetch-rs
<pre>   Compiling gethostname v1.1.0
   Compiling glob v0.3.3
   Compiling fastfetch-rs v0.1.7 (/nix/var/nix/builds/nix-81818-1935999926/source)
error[E0432]: unresolved import `nix::sys::sysinfo`
   --&gt; src/main.rs:7:16
    |
  7 | use nix::sys::{sysinfo, utsname::uname};
    |                ^^^^^^^ no `sysinfo` in `sys`
    |
note: found an item that was configured out
   --&gt; /nix/var/nix/builds/nix-81818-1935999926/fastfetch-rs-0.1.7-vendor/source-registry-0/nix-0.31.3/src/sys/mod.rs:159:9
    |
157 | #[cfg(linux_android)]
    |       ------------- the item is gated here
158 | #[allow(missing_docs)]
159 | pub mod sysinfo;
    |         ^^^^^^^

For more information about this error, try `rustc --explain E0432`.
error: could not compile `fastfetch-rs` (bin &quot;fastfetch-rs&quot;) due to 1 previous error</pre>
