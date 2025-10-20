From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glang: init at 0.2.0
Date: Mon, 20 Oct 2025 06:50:58 +0000
Message-ID: <453737.c3420797605@nixpkgs.nixlore.dev>
In-Reply-To: <453737@nixpkgs.nixlore.dev>
References: <453737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453737#issuecomment-3420797605
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453737`
Commit: [`d26562cc97fd03c79e9a3774d31b3357134d6cc9`](https://github.com/NixOS/nixpkgs/commit/d26562cc97fd03c79e9a3774d31b3357134d6cc9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d26562cc97fd03c79e9a3774d31b3357134d6cc9..pull/453737/head))
Merge: [`86320adcdfdcef9a17db1c99f071a4be9b3630d5`](https://github.com/NixOS/nixpkgs/commit/86320adcdfdcef9a17db1c99f071a4be9b3630d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18644330538

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453737-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6xfzn4d057z7d86y2j8sby6wv3h1f40i-glang-0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453737-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2kdrvkk9x7d8y5425p45cnfdf3zp7g1-glang-0.1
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
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- glang

---

Error logs: `x86_64-darwin`

glang
<pre>  Downloading glang-latest for macOS
    -&gt; Retrieving package data

stderr:

thread &#x27;reqwest-internal-sync-runtime&#x27; panicked at /nix/build/nix-9409-96932974/glang-0.1-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;main&#x27; panicked at /nix/build/nix-9409-96932974/glang-0.1-vendor/reqwest-0.12.24/src/blocking/client.rs:1523:5:
event loop thread panicked

failures:
    crates/glang-package-manager/src/components.rs - components::update_self (line 13)

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.06s

error: doctest failed, to rerun pass `-p glang-package-manager --doc`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- glang

---

Error logs: `aarch64-darwin`

glang
<pre>  Downloading glang-latest for macOS
    -&gt; Retrieving package data

stderr:

thread &#x27;reqwest-internal-sync-runtime&#x27; panicked at /nix/build/nix-5672-2004406057/glang-0.1-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;main&#x27; panicked at /nix/build/nix-5672-2004406057/glang-0.1-vendor/reqwest-0.12.24/src/blocking/client.rs:1523:5:
event loop thread panicked

failures:
    crates/glang-package-manager/src/components.rs - components::update_self (line 13)

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: doctest failed, to rerun pass `-p glang-package-manager --doc`</pre>
