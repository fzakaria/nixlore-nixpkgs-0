From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holo-cli: 0.5.0-unstable-2025-09-22 -> 0-unstable-2026-04-28
Date: Sat, 10 Jan 2026 11:45:17 +0000
Message-ID: <473191.c3732499680@nixpkgs.nixlore.dev>
In-Reply-To: <473191@nixpkgs.nixlore.dev>
References: <473191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473191#issuecomment-3732499680
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473191`
Commit: [`a10ceb734b498ea6614584b314263d74dde272e3`](https://github.com/NixOS/nixpkgs/commit/a10ceb734b498ea6614584b314263d74dde272e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a10ceb734b498ea6614584b314263d74dde272e3..pull/473191/head))
Merge: [`c69f97fe00567dca6ef0f3eb0aa6676b94a406a9`](https://github.com/NixOS/nixpkgs/commit/c69f97fe00567dca6ef0f3eb0aa6676b94a406a9)

Logs: https://github.com/themadbit/nixpkgs-review-gha/actions/runs/20877670845

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- holo-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- holo-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- holo-cli

---

Error logs: `x86_64-darwin`

holo-cli
<pre>  -- Configuring incomplete, errors occurred!

  --- stderr
  CMake Error at /nix/store/zn5d8gi074jvlj2b05afp7cp0f3b1cj1-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
    Could NOT find PCRE2 (missing: PCRE2_LIBRARY) (Required is at least version
    &quot;10.21&quot;)
  Call Stack (most recent call first):
    /nix/store/zn5d8gi074jvlj2b05afp7cp0f3b1cj1-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
    CMakeModules/FindPCRE2.cmake:63 (find_package_handle_standard_args)
    CMakeLists.txt:409 (find_package)

  thread &#x27;main&#x27; (252111) panicked at /nix/build/nix-53110-2503342799/holo-cli-0.5.0-unstable-2026-01-03-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- holo-cli

---

Error logs: `aarch64-darwin`

holo-cli
<pre>  -- Configuring incomplete, errors occurred!

  --- stderr
  CMake Error at /nix/store/syg57akx2cvcc8kamsravsxf1gypwvlv-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
    Could NOT find PCRE2 (missing: PCRE2_LIBRARY) (Required is at least version
    &quot;10.21&quot;)
  Call Stack (most recent call first):
    /nix/store/syg57akx2cvcc8kamsravsxf1gypwvlv-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
    CMakeModules/FindPCRE2.cmake:63 (find_package_handle_standard_args)
    CMakeLists.txt:409 (find_package)

  thread &#x27;main&#x27; (39520) panicked at /nix/build/nix-4886-3540397436/holo-cli-0.5.0-unstable-2026-01-03-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
