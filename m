From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratisd: enable on all linux platforms
Date: Sun, 11 Oct 2026 04:50:29 +0000
Message-ID: <572487.c6105580903@nixpkgs.nixlore.dev>
In-Reply-To: <572487@nixpkgs.nixlore.dev>
References: <572487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572487#issuecomment-6105580903
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572487`
Commit: `9bd637dbda198a3a543ff2be67f7e3d06722324b`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- blivet-gui
- python313Packages.blivet
- python314Packages.blivet
- stratisd

---

stratisd
<pre>--no-default-features --features udev_scripts \
 \
-- -C target-feature=+crt-static
   Compiling stratisd v3.9.3 (/build/source)
warning: linker stderr: /nix/store/j2f02jl7pb3wcljmqh602j0pa6rkxd31-binutils-2.46/bin/ld.bfd: /nix/store/ajnghkwrznnkzq36mnm2j78l67f6d8ry-rustc-1.98.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd-0ca06bdb010104de.rlib(std-0ca06bdb010104de.std.8896fba29c24e212-cgu.04.rcgu.o): in function `std::sys::net::connection::socket::lookup_host::{closure#0}&#x27;:
         std.8896fba29c24e212-cgu.04:(.text._RNCNvNtNtNtNtCsbJ3YHzKrkCA_3std3sys3net10connection6socket11lookup_host0Bb_.llvm.3984972217077369439+0x44): Using &#x27;getaddrinfo&#x27; in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
         /nix/store/j2f02jl7pb3wcljmqh602j0pa6rkxd31-binutils-2.46/bin/ld.bfd: /nix/store/ajnghkwrznnkzq36mnm2j78l67f6d8ry-rustc-1.98.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd-0ca06bdb010104de.rlib(std-0ca06bdb010104de.std.8896fba29c24e212-cgu.02.rcgu.o): in function `std::env::home_dir&#x27;:
         std.8896fba29c24e212-cgu.02:(.text._RNvNtCsbJ3YHzKrkCA_3std3env8home_dir+0x114): Using &#x27;getpwuid_r&#x27; in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
  |
  = note: `#[warn(linker_messages)]` on by default
  = note: the `linker_messages` lint ignores `-D warnings`

warning: linker stdout: /nix/store/j2f02jl7pb3wcljmqh602j0pa6rkxd31-binutils-2.46/bin/ld.bfd: /nix/store/ajnghkwrznnkzq36mnm2j78l67f6d8ry-rustc-1.98.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd-0ca06bdb010104de.rlib(std-0ca06bdb010104de.std.8896fba29c24e212-cgu.04.rcgu.o): note: the message above does not take linker garbage collection into account
         /nix/store/j2f02jl7pb3wcljmqh602j0pa6rkxd31-binutils-2.46/bin/ld.bfd: /nix/store/ajnghkwrznnkzq36mnm2j78l67f6d8ry-rustc-1.98.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd-0ca06bdb010104de.rlib(std-0ca06bdb010104de.std.8896fba29c24e212-cgu.02.rcgu.o): note: the message above does not take linker garbage collection into account

warning: `stratisd` (bin &quot;stratis-str-cmp&quot;) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 2.45s
$	not a dynamic executable
stratis-str-cmp is not statically linked
make: *** [Makefile:412: stratis-str-cmp] Error 1</pre>
