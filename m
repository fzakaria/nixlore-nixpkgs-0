From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb: 2.6.1 -> 3.0.4
Date: Mon, 16 Mar 2026 10:37:45 +0000
Message-ID: <492466.c4066712874@nixpkgs.nixlore.dev>
In-Reply-To: <492466@nixpkgs.nixlore.dev>
References: <492466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492466#issuecomment-4066712874
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492466`
Commit: `bd6c28dde4bb7a0fe6992e4ebf54396e9deb755d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- surrealdb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- surrealdb

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- surrealdb

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- surrealdb

---

Error logs: `x86_64-darwin`

surrealdb
<pre>  OUT_DIR = Some(/nix/var/nix/builds/nix-87150-1259692235/source/target/x86_64-apple-darwin/release/build/wasm-opt-sys-b7cc8975fff82a38/out)
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  TARGET = Some(x86_64-apple-darwin)
  cargo:rerun-if-env-changed=MACOSX_DEPLOYMENT_TARGET
  MACOSX_DEPLOYMENT_TARGET = Some(14.0)
  HOST = Some(x86_64-apple-darwin)
  cargo:rerun-if-env-changed=CXXFLAGS
  CXXFLAGS = None
  cargo:rerun-if-env-changed=HOST_CXXFLAGS
  HOST_CXXFLAGS = None
  cargo:rerun-if-env-changed=CXXFLAGS_x86_64_apple_darwin
  CXXFLAGS_x86_64_apple_darwin = None
  cargo:rerun-if-env-changed=CXXFLAGS_x86_64-apple-darwin
  CXXFLAGS_x86_64-apple-darwin = None

  --- stderr
  Error: C++ compiler does not support `-std=c++17` flag
warning: build failed, waiting for other jobs to finish...</pre>

---

Error logs: `aarch64-darwin`

surrealdb
<pre>  OUT_DIR = Some(/nix/var/nix/builds/nix-98558-4107998617/source/target/aarch64-apple-darwin/release/build/wasm-opt-sys-60f37d6c0bbce619/out)
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  TARGET = Some(aarch64-apple-darwin)
  cargo:rerun-if-env-changed=MACOSX_DEPLOYMENT_TARGET
  MACOSX_DEPLOYMENT_TARGET = Some(14.0)
  HOST = Some(aarch64-apple-darwin)
  cargo:rerun-if-env-changed=CXXFLAGS
  CXXFLAGS = None
  cargo:rerun-if-env-changed=HOST_CXXFLAGS
  HOST_CXXFLAGS = None
  cargo:rerun-if-env-changed=CXXFLAGS_aarch64_apple_darwin
  CXXFLAGS_aarch64_apple_darwin = None
  cargo:rerun-if-env-changed=CXXFLAGS_aarch64-apple-darwin
  CXXFLAGS_aarch64-apple-darwin = None

  --- stderr
  Error: C++ compiler does not support `-std=c++17` flag
warning: build failed, waiting for other jobs to finish...</pre>
