From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-plumbing: init at 0.0.3
Date: Sat, 16 Aug 2025 11:25:19 +0000
Message-ID: <434177.c3193600256@nixpkgs.nixlore.dev>
In-Reply-To: <434177@nixpkgs.nixlore.dev>
References: <434177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434177#issuecomment-3193600256
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434177`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17007565416

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434177-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6az353sg33fxapd23z6n7h6rx7y02lp-cargo-plumbing-0.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434177-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ld6cqaq05z1yinscqzypb49phb937w0n-cargo-plumbing-0.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-plumbing

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-plumbing

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cargo-plumbing

---

Error logs: `x86_64-darwin`

cargo-plumbing
<pre>
---- read_lockfile::package_with_varying_deps_sources stdout ----

thread 'read_lockfile::package_with_varying_deps_sources' panicked at /nix/build/nix-build-cargo-plumbing-0.0.3.drv-3273-3450197873/cargo-plumbing-0.0.3-vendor/cargo-test-support-0.7.4/src/registry.rs:739:57:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- write_lockfile::package_with_varying_deps_sources stdout ----

thread 'write_lockfile::package_with_varying_deps_sources' panicked at /nix/build/nix-build-cargo-plumbing-0.0.3.drv-3273-3450197873/cargo-plumbing-0.0.3-vendor/cargo-test-support-0.7.4/src/registry.rs:739:57:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

failures:
    lock_dependencies::package_with_varying_deps_sources
    read_lockfile::package_with_varying_deps_sources
    write_lockfile::package_with_varying_deps_sources

test result: FAILED. 44 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 11.74s

error: test failed, to rerun pass `--test testsuite`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cargo-plumbing

---

Error logs: `aarch64-darwin`

cargo-plumbing
<pre>
---- read_lockfile::package_with_varying_deps_sources stdout ----

thread 'read_lockfile::package_with_varying_deps_sources' panicked at /nix/build/nix-build-cargo-plumbing-0.0.3.drv-3484-902951550/cargo-plumbing-0.0.3-vendor/cargo-test-support-0.7.4/src/registry.rs:739:57:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- write_lockfile::package_with_varying_deps_sources stdout ----

thread 'write_lockfile::package_with_varying_deps_sources' panicked at /nix/build/nix-build-cargo-plumbing-0.0.3.drv-3484-902951550/cargo-plumbing-0.0.3-vendor/cargo-test-support-0.7.4/src/registry.rs:739:57:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

failures:
    lock_dependencies::package_with_varying_deps_sources
    read_lockfile::package_with_varying_deps_sources
    write_lockfile::package_with_varying_deps_sources

test result: FAILED. 44 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.46s

error: test failed, to rerun pass `--test testsuite`</pre>
