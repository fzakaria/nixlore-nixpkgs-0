From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holo-cli: 0.5.0-unstable-2025-09-22 -> 0-unstable-2026-04-28
Date: Thu, 25 Dec 2025 06:24:14 +0000
Message-ID: <473191.c3691001556@nixpkgs.nixlore.dev>
In-Reply-To: <473191@nixpkgs.nixlore.dev>
References: <473191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473191#issuecomment-3691001556
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473191`
Commit: [`4badb4ec01f8b2e58eb5ef52a90712deceb91042`](https://github.com/NixOS/nixpkgs/commit/4badb4ec01f8b2e58eb5ef52a90712deceb91042) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4badb4ec01f8b2e58eb5ef52a90712deceb91042..pull/473191/head))
Merge: [`537c0ea37b594c303295e87036cbd50233ca6cdc`](https://github.com/NixOS/nixpkgs/commit/537c0ea37b594c303295e87036cbd50233ca6cdc)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/20500154743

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
  CMake Error at /nix/store/i7c7r2g0zycvi7wh3rnw1dx3aglbvw2d-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
    Could NOT find PCRE2 (missing: PCRE2_LIBRARY) (Required is at least version
    &quot;10.21&quot;)
  Call Stack (most recent call first):
    /nix/store/i7c7r2g0zycvi7wh3rnw1dx3aglbvw2d-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
    CMakeModules/FindPCRE2.cmake:63 (find_package_handle_standard_args)
    CMakeLists.txt:409 (find_package)

  thread &#x27;main&#x27; (117718) panicked at /nix/build/nix-20946-4293525425/holo-cli-0.5.0-unstable-2025-12-19-vendor/cmake-0.1.54/src/lib.rs:1119:5:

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
  CMake Error at /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
    Could NOT find PCRE2 (missing: PCRE2_LIBRARY) (Required is at least version
    &quot;10.21&quot;)
  Call Stack (most recent call first):
    /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
    CMakeModules/FindPCRE2.cmake:63 (find_package_handle_standard_args)
    CMakeLists.txt:409 (find_package)

  thread &#x27;main&#x27; (122187) panicked at /nix/build/nix-24208-3053416985/holo-cli-0.5.0-unstable-2025-12-19-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
