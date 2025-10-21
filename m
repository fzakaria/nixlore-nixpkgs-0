From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 7.0 -> 9.1
Date: Tue, 21 Oct 2025 07:46:49 +0000
Message-ID: <454109.c3425234833@nixpkgs.nixlore.dev>
In-Reply-To: <454109@nixpkgs.nixlore.dev>
References: <454109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454109#issuecomment-3425234833
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454109`

Logs: https://github.com/Emin017/nixpkgs-review-gha/actions/runs/18676289510

---
### `x86_64-linux` (sandbox = true)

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
    Could not find a configuration file for package &quot;slang&quot; that is compatible
    with requested version &quot;7.0&quot;.

    The following configuration files were considered but not accepted:

      /nix/store/ggck5awrzs30in7ivn27gnpb7731k1qr-sv-lang-9.1/lib/cmake/slang/slangConfig.cmake, version: 9.1.0

  thread &#x27;main&#x27; panicked at /build/veridian-0-unstable-2024-12-25-vendor/cmake-0.1.50/src/lib.rs:1098:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- veridian

  :white_check_mark: 1 package built:

- sv-lang

---

Error logs: `aarch64-linux`

veridian
<pre>
  --- stderr
  CMake Error at CMakeLists.txt:9 (find_package):
    Could not find a configuration file for package &quot;slang&quot; that is compatible
    with requested version &quot;7.0&quot;.

    The following configuration files were considered but not accepted:

      /nix/store/ccql01xp7g5hfsi4bxx51gyv1dbjbnl4-sv-lang-9.1/lib/cmake/slang/slangConfig.cmake, version: 9.1.0

  thread &#x27;main&#x27; panicked at /build/veridian-0-unstable-2024-12-25-vendor/cmake-0.1.50/src/lib.rs:1098:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
