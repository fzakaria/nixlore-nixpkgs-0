From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vite-plus: init at 0.1.18
Date: Fri, 24 Apr 2026 18:34:55 +0000
Message-ID: <500492.c4315452409@nixpkgs.nixlore.dev>
In-Reply-To: <500492@nixpkgs.nixlore.dev>
References: <500492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500492#issuecomment-4315452409
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500492`
Commit: [`1af3f381ec5456974338bc996e5b8714e1fab608`](https://github.com/NixOS/nixpkgs/commit/1af3f381ec5456974338bc996e5b8714e1fab608) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1af3f381ec5456974338bc996e5b8714e1fab608..pull/500492/head))
Merge: [`31495aef4fe35cab9b8b09f376e5d3338134199c`](https://github.com/NixOS/nixpkgs/commit/31495aef4fe35cab9b8b09f376e5d3338134199c)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/24905054819

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vite-plus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vite-plus

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- vite-plus

---

Error logs: `aarch64-darwin`

vite-plus
<pre>   Compiling vite_error v0.0.0 (/nix/build/nix-11995-2507380074/source/crates/vite_error)
   Compiling oxc_str v0.123.0
   Compiling oxc_ast_macros v0.123.0
   Compiling fspy_shared_unix v0.0.0 (https://github.com/voidzero-dev/vite-task.git?rev=076cef486127e6cd1fefc58945f00dac316888ca#076cef48)
   Compiling rand v0.9.2
   Compiling directories v6.0.0
error: failed to run custom build command for `fspy v0.1.0 (https://github.com/voidzero-dev/vite-task.git?rev=076cef486127e6cd1fefc58945f00dac316888ca#076cef48)`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-11995-2507380074/source/target/release/build/fspy-5ec2a91c72104702/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs

  --- stderr
  Error: Failed to fetch macOS binaries

  Caused by:
      0: Failed to get ok response from https://github.com/branchseer/oils-for-unix-build/releases/download/oils-for-unix-0.37.0/oils-for-unix-0.37.0-darwin-arm64.tar.gz
      1: No such file or directory (os error 2)
warning: build failed, waiting for other jobs to finish...</pre>
