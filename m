From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper-estimator: Fix missing `libgit2` dependencies
Date: Fri, 13 Nov 2026 08:42:41 +0000
Message-ID: <587557.c6848236588@nixpkgs.nixlore.dev>
In-Reply-To: <587557@nixpkgs.nixlore.dev>
References: <587557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587557#issuecomment-6848236588
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587557`
Commit: `e9e91d977fc269121e3ee940706959473b376012`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- klipper-estimator

---

klipper-estimator
<pre>  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig:/nix/store/90a7sjhrk6w7f3qcnz54pnn2nfm7ik5p-libgit2-1.9.7-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags libgit2 libgit2 &gt;= 1.7.2 libgit2 &lt; 1.8.0

  The system library `libgit2` required by crate `libgit2-sys` was not found.
  The file `libgit2.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig
      - /nix/store/90a7sjhrk6w7f3qcnz54pnn2nfm7ik5p-libgit2-1.9.7-dev/lib/pkgconfig

  HINT: you may need to install a package such as libgit2, libgit2-dev or libgit2-devel.

  --- stderr

  thread &#x27;main&#x27; (2190) panicked at /build/klipper-estimator-3.7.3-vendor/source-registry-0/libgit2-sys-0.16.2+1.7.2/build.rs:39:13:
  The environment variable `LIBGIT2_NO_VENDOR` has been set but no compatible system libgit2 could be found.
  The build is now aborting. To disable, unset the variable or use `LIBGIT2_NO_VENDOR=0`.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
