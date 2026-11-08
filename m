From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdelta: 3.1.0 -> 3.2.2
Date: Sun, 08 Nov 2026 21:24:09 +0000
Message-ID: <585119.c6727318940@nixpkgs.nixlore.dev>
In-Reply-To: <585119@nixpkgs.nixlore.dev>
References: <585119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585119#issuecomment-6727318940
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585119`
Commit: `8f15b7372af5b749bdd61d3ccc7fe85e17df513c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- oxyromon

  ✅ 4 packages built:

- fwup
- uhexen2
- xdelta
- am2rlauncher

---

oxyromon
<pre>
  thread &#x27;main&#x27; (800) panicked at /build/oxyromon-0.24.0-vendor/source-registry-0/zstd-sys-2.1.0+zstd.1.5.7/build.rs:201:10:
  Can&#x27;t probe for zstd in pkg-config:
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd

  pkg-config output:
    Package libzstd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libzstd.pc&#x27;
    to the PKG_CONFIG_PATH environment variable
    No package &#x27;libzstd&#x27; found

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  The PKG_CONFIG_PATH environment variable is not set.

  HINT: if you have installed the library, try setting PKG_CONFIG_PATH to the directory containing `libzstd.pc`.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
