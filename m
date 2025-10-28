From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glang: init at 0.2.0
Date: Tue, 28 Oct 2025 20:56:41 +0000
Message-ID: <453737.c3458450714@nixpkgs.nixlore.dev>
In-Reply-To: <453737@nixpkgs.nixlore.dev>
References: <453737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453737#issuecomment-3458450714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453737`
Commit: [`6f983484a6ac1373acc1681325e894bc3acf8e56`](https://github.com/NixOS/nixpkgs/commit/6f983484a6ac1373acc1681325e894bc3acf8e56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f983484a6ac1373acc1681325e894bc3acf8e56..pull/453737/head))
Merge: [`99270795539efb84b3a1b8a3d2b121fba477fb49`](https://github.com/NixOS/nixpkgs/commit/99270795539efb84b3a1b8a3d2b121fba477fb49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18888649820

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453737-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gz8mg8dssp9dw3f2yjv7njrckwi1jciv-glang-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453737-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aa6j9lyi6jmx0jc9wx81npbx488apswj-glang-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glang

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- glang

---

Error logs: `x86_64-darwin`

glang
<pre>  Downloading glang-latest for macOS
    -&gt; Retrieving package data

stderr:

thread &#x27;reqwest-internal-sync-runtime&#x27; panicked at /nix/build/nix-12585-3120922115/glang-0.1.2-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;main&#x27; panicked at /nix/build/nix-12585-3120922115/glang-0.1.2-vendor/reqwest-0.12.24/src/blocking/client.rs:1523:5:
event loop thread panicked

failures:
    crates/glang-package-manager/src/components.rs - components::update_self (line 13)

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.04s

error: doctest failed, to rerun pass `-p glang-package-manager --doc`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- glang

---

Error logs: `aarch64-darwin`

glang
<pre>  Downloading glang-latest for macOS
    -&gt; Retrieving package data

stderr:

thread &#x27;reqwest-internal-sync-runtime&#x27; panicked at /nix/build/nix-6407-2731965198/glang-0.1.2-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;main&#x27; panicked at /nix/build/nix-6407-2731965198/glang-0.1.2-vendor/reqwest-0.12.24/src/blocking/client.rs:1523:5:
event loop thread panicked

failures:
    crates/glang-package-manager/src/components.rs - components::update_self (line 13)

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: doctest failed, to rerun pass `-p glang-package-manager --doc`</pre>
