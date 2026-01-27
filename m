From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimage: init at 0.12.3
Date: Tue, 27 Jan 2026 07:50:11 +0000
Message-ID: <483922.c3803641411@nixpkgs.nixlore.dev>
In-Reply-To: <483922@nixpkgs.nixlore.dev>
References: <483922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483922#issuecomment-3803641411
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some issues with the build on `x86_64-linux`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483922`
Commit: `f9c90fb96541f3aee473f506cb78e0b70fb2ee8c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rimage

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

rimage
<pre>

  --- aom_configure: Detected CPU: x86_64
  Running C compiler test: pie_check
  C Compiler test pie_check failed.
  CMake Error at build/cmake/aom_optimization.cmake:219 (message):
    Unsupported nasm: multipass optimization not supported.
  Call Stack (most recent call first):
    build/cmake/aom_configure.cmake:170 (test_nasm)
    CMakeLists.txt:73 (include)

  thread &#x27;main&#x27; (1331) panicked at /build/rimage-0.12.2-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
