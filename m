From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio-server: 3.11.0 -> 3.12.0
Date: Sun, 08 Nov 2026 00:19:19 +0000
Message-ID: <583305.c6714960963@nixpkgs.nixlore.dev>
In-Reply-To: <583305@nixpkgs.nixlore.dev>
References: <583305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583305#issuecomment-6714960963
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583305`
Commit: `6ace99599bcc89cedd3aac012a4e72625c75e750`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- wealthfolio-server

---

Error logs: `x86_64-linux`

wealthfolio-server
<pre>  thread &#x27;main&#x27; (1370) panicked at /build/wealthfolio-server-3.12.0-vendor/source-registry-0/zstd-sys-2.1.2+zstd.1.5.7/build.rs:231:10:
  Can&#x27;t probe for zstd in pkg-config:
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd

  pkg-config output:
    Package libzstd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libzstd.pc&#x27;
    to the PKG_CONFIG_PATH environment variable
    No package &#x27;libzstd&#x27; found

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
