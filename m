From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vite-plus: init at 0.1.18
Date: Mon, 16 Mar 2026 21:20:38 +0000
Message-ID: <500492.c4070662393@nixpkgs.nixlore.dev>
In-Reply-To: <500492@nixpkgs.nixlore.dev>
References: <500492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500492#issuecomment-4070662393
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500492`
Commit: [`edc5e4a4ba9def5cf6c49c489c05faca3209d4cf`](https://github.com/NixOS/nixpkgs/commit/edc5e4a4ba9def5cf6c49c489c05faca3209d4cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edc5e4a4ba9def5cf6c49c489c05faca3209d4cf..pull/500492/head))
Merge: [`4c3eeab92109b39c0e636b314d4232ecd6a0eae3`](https://github.com/NixOS/nixpkgs/commit/4c3eeab92109b39c0e636b314d4232ecd6a0eae3)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/23165768752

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
<pre>   Compiling supports-color v3.0.2
   Compiling tracing-subscriber v0.3.22
   Compiling fspy_shared_unix v0.0.0 (https://github.com/voidzero-dev/vite-task.git?rev=398a147fd1ed42a88585d3a9481f200c3e56a2f4#398a147f)
   Compiling rand v0.9.2
   Compiling darling_macro v0.20.11
   Compiling directories v6.0.0
error: failed to run custom build command for `fspy v0.1.0 (https://github.com/voidzero-dev/vite-task.git?rev=398a147fd1ed42a88585d3a9481f200c3e56a2f4#398a147f)`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-30186-440898409/source/target/release/build/fspy-07313118a43b5ddf/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs

  --- stderr
  Error: Failed to fetch macOS binaries

  Caused by:
      0: Failed to get ok response from https://github.com/branchseer/oils-for-unix-build/releases/download/oils-for-unix-0.37.0/oils-for-unix-0.37.0-darwin-arm64.tar.gz
      1: No such file or directory (os error 2)
warning: build failed, waiting for other jobs to finish...</pre>
