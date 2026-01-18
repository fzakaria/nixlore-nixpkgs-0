From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu-lint: init at 0.1.1
Date: Sun, 18 Jan 2026 22:53:38 +0000
Message-ID: <481302.c3765838231@nixpkgs.nixlore.dev>
In-Reply-To: <481302@nixpkgs.nixlore.dev>
References: <481302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481302#issuecomment-3765838231
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481302`
Commit: `50c4bdce37973f00791dfe101cabd6470ef5285b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nu-lint

---

Error logs: `aarch64-darwin`

nu-lint
<pre>   Compiling supports-color v3.0.2
   Compiling sysinfo v0.37.2
   Compiling backtrace-ext v0.2.1
   Compiling dirs v6.0.0
   Compiling libproc v0.14.11
   Compiling miette-derive v7.6.0
   Compiling typetag-impl v0.2.21
   Compiling mach2 v0.4.3
   Compiling is_terminal_polyfill v1.70.2
   Compiling unicode-width v0.1.14
error: failed to run custom build command for `libproc v0.14.11`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-32647-3421894485/source/target/release/build/libproc-eb7fcc06d822c1b3/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; (7364987) panicked at /nix/var/nix/builds/nix-32647-3421894485/nu-lint-0.0.131-vendor/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
