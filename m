From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycwd: init at 5676daf
Date: Mon, 15 Dec 2025 22:06:25 +0000
Message-ID: <471155.c3657805364@nixpkgs.nixlore.dev>
In-Reply-To: <471155@nixpkgs.nixlore.dev>
References: <471155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471155#issuecomment-3657805364
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471155`
Commit: [`1d70caad31153c6c435be10036fd99bcbadf4fb5`](https://github.com/NixOS/nixpkgs/commit/1d70caad31153c6c435be10036fd99bcbadf4fb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d70caad31153c6c435be10036fd99bcbadf4fb5..pull/471155/head))
Merge: [`0341251c23037ee2c57e945bbadfe81f37b3a1a4`](https://github.com/NixOS/nixpkgs/commit/0341251c23037ee2c57e945bbadfe81f37b3a1a4)

Logs: https://github.com/adamperkowski/nixpkgs-review-gha/actions/runs/20248708609

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ycwd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ycwd

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ycwd

---

Error logs: `x86_64-darwin`

ycwd
<pre>   Compiling num-traits v0.2.19
   Compiling rustix v0.38.43
   Compiling bitflags v2.8.0
   Compiling adler2 v2.0.0
   Compiling cfg-if v1.0.0
   Compiling crc32fast v1.4.2
   Compiling chrono v0.4.39
   Compiling errno v0.3.10
   Compiling miniz_oxide v0.8.3
   Compiling procfs v0.17.0
   Compiling hex v0.4.3
   Compiling procfs-core v0.17.0
error: failed to run custom build command for `procfs v0.17.0`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-15993-3094009161/source/target/release/build/procfs-77a81d90608b3ccb/build-script-build` (exit status: 1)
  --- stderr
  Building procfs on an for a unsupported platform. Currently only linux and android are supported
  (Your current target_os is macos)
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ycwd

---

Error logs: `aarch64-darwin`

ycwd
<pre>   Compiling iana-time-zone v0.1.61
   Compiling num-traits v0.2.19
   Compiling rustix v0.38.43
   Compiling cfg-if v1.0.0
   Compiling bitflags v2.8.0
   Compiling adler2 v2.0.0
   Compiling miniz_oxide v0.8.3
   Compiling chrono v0.4.39
   Compiling errno v0.3.10
   Compiling crc32fast v1.4.2
   Compiling hex v0.4.3
   Compiling procfs v0.17.0
error: failed to run custom build command for `procfs v0.17.0`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-9356-1543643482/source/target/release/build/procfs-430b4c48819c8e2e/build-script-build` (exit status: 1)
  --- stderr
  Building procfs on an for a unsupported platform. Currently only linux and android are supported
  (Your current target_os is macos)
warning: build failed, waiting for other jobs to finish...</pre>
