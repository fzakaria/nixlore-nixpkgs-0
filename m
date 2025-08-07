From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onion-lang: init at 0.2.7
Date: Thu, 07 Aug 2025 06:39:01 +0000
Message-ID: <431664.c3162704570@nixpkgs.nixlore.dev>
In-Reply-To: <431664@nixpkgs.nixlore.dev>
References: <431664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431664#issuecomment-3162704570
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431664`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16796848360

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- onion-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- onion-lang

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- onion-lang

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- onion-lang

---

Error logs: `aarch64-darwin`

onion-lang
<pre>        |                                                                                             ^
  2 warnings generated.
  Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  /nix/build/nix-build-onion-lang-0.2.7.drv-4709-3309270897/sysv-863d69.s:27:2: error: invalid CFI advance_loc expression
   .cfi_def_cfa x1, 40;
   ^
  /nix/build/nix-build-onion-lang-0.2.7.drv-4709-3309270897/sysv-863d69.s:188:2: error: invalid CFI advance_loc expression
   .cfi_adjust_cfa_offset (8*2 + (8 * 16 + 8 * 8) + 64)
   ^
  make[2]: *** [Makefile:1296: src/aarch64/sysv.lo] Error 1
  make[1]: *** [Makefile:1397: install-recursive] Error 1
  make: *** [Makefile:3158: install] Error 2

  thread 'main' panicked at /nix/build/nix-build-onion-lang-0.2.7.drv-4709-3309270897/onion-lang-0.2.7-vendor/libffi-sys-2.3.0/build/common.rs:8:5:
  Building libffi
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
