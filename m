From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimage: init at 0.12.3
Date: Fri, 06 Feb 2026 07:13:46 +0000
Message-ID: <483922.c3858455173@nixpkgs.nixlore.dev>
In-Reply-To: <483922@nixpkgs.nixlore.dev>
References: <483922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483922#issuecomment-3858455173
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483922`
Commit: [`54d1164db5738df864a687af8b26322d57542ee0`](https://github.com/NixOS/nixpkgs/commit/54d1164db5738df864a687af8b26322d57542ee0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54d1164db5738df864a687af8b26322d57542ee0..pull/483922/head))
Merge: [`6fa7b1e65385884be0c5df735108d865c34005ad`](https://github.com/NixOS/nixpkgs/commit/6fa7b1e65385884be0c5df735108d865c34005ad)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/21741389174

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rimage

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rimage

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rimage

---

Error logs: `x86_64-darwin`

rimage
<pre>   Compiling mozjpeg v0.10.13
warning: rimage@0.12.2: &quot;This build script is only for windows target, skipping...&quot;
   Compiling lcms2 v6.1.1
   Compiling webp v0.3.1
   Compiling libavif v0.14.0
   Compiling indicatif-log-bridge v0.2.3
   Compiling zune-imageprocs v0.5.0-rc0
   Compiling clap v4.5.53
   Compiling fast_image_resize v5.4.0
   Compiling pretty_env_logger v0.5.0
   Compiling rimage v0.12.2 (/nix/build/nix-5319-1720423397/source)
    Finished `release` profile [optimized] target(s) in 9m 26s
     Running unittests src/lib.rs (target/x86_64-apple-darwin/release/deps/rimage-1ec3aa671c3d48d8)

running 40 tests
test codecs::avif::decoder::tests::decode ... ok
error: test failed, to rerun pass `--lib`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-5319-1720423397/source/target/x86_64-apple-darwin/release/deps/rimage-1ec3aa671c3d48d8` (signal: 11, SIGSEGV: invalid memory reference)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rimage
