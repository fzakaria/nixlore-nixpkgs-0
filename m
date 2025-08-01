From: "ayanbanrj" <ayanbanrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 7.0 -> 9.0
Date: Fri, 01 Aug 2025 13:23:36 +0000
Message-ID: <430115.c3144584769@nixpkgs.nixlore.dev>
In-Reply-To: <430115@nixpkgs.nixlore.dev>
References: <430115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430115#issuecomment-3144584769
X-GitHub-Login: ayanbanrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430115`
Commit: `55d6a6e2b2305fb4de61cc9d08de080aa3d6b40d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- veridian

  :white_check_mark: 1 package built:

- sv-lang

---

Error logs: `x86_64-linux`

veridian
<pre>
  --- stderr
  CMake Error at CMakeLists.txt:9 (find_package):
    Could not find a configuration file for package "slang" that is compatible
    with requested version "7.0".

    The following configuration files were considered but not accepted:

      /nix/store/g8vag8pdg3ir8a7czg2y2p7sich9h1d7-sv-lang-9.0/lib/cmake/slang/slangConfig.cmake, version: 9.0.0

  thread 'main' panicked at /build/veridian-0-unstable-2024-12-25-vendor/cmake-0.1.50/src/lib.rs:1098:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
