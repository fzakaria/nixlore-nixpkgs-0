From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holo-cli: 0.5.0-unstable-2025-09-22 -> 0.5.0-unstable-2025-12-19
Date: Fri, 09 Jan 2026 10:10:16 +0000
Message-ID: <478347.c3728243496@nixpkgs.nixlore.dev>
In-Reply-To: <478347@nixpkgs.nixlore.dev>
References: <478347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478347#issuecomment-3728243496
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478347`
Commit: [`ceccf826d23128ad111f117f94f15dd788b773de`](https://github.com/NixOS/nixpkgs/commit/ceccf826d23128ad111f117f94f15dd788b773de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ceccf826d23128ad111f117f94f15dd788b773de..pull/478347/head))
Merge: [`8d7135551840356462a21e002cea519246a613fd`](https://github.com/NixOS/nixpkgs/commit/8d7135551840356462a21e002cea519246a613fd)

Logs: https://github.com/themadbit/nixpkgs-review-gha/actions/runs/20847998103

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

  thread &#x27;main&#x27; (71946) panicked at /nix/build/nix-9054-1298114174/holo-cli-0.5.0-unstable-2025-12-19-vendor/cmake-0.1.54/src/lib.rs:1119:5:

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

  thread &#x27;main&#x27; (51744) panicked at /nix/build/nix-7365-77939284/holo-cli-0.5.0-unstable-2025-12-19-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
