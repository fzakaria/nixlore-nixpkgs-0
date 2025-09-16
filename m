From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-sync-rs: init at 0.3.1
Date: Tue, 16 Sep 2025 04:49:21 +0000
Message-ID: <434160.c3295166076@nixpkgs.nixlore.dev>
In-Reply-To: <434160@nixpkgs.nixlore.dev>
References: <434160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434160#issuecomment-3295166076
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434160`
Commit: [`636a7be2e265f51e25b9968f270b7a775cdf35f0`](https://github.com/NixOS/nixpkgs/commit/636a7be2e265f51e25b9968f270b7a775cdf35f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/636a7be2e265f51e25b9968f270b7a775cdf35f0..pull/434160/head))
Merge: [`40c80d67482b8049507885435a67264ddbd40f22`](https://github.com/NixOS/nixpkgs/commit/40c80d67482b8049507885435a67264ddbd40f22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17754671638

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434160-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mmc4h06h6f5awghb0nsvsyirm2zzaimx-git-sync-rs-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434160-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dxkl4yj05f8skp6804r0m4fschvfq0hp-git-sync-rs-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-sync-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-sync-rs

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- git-sync-rs

---

Error logs: `x86_64-darwin`

git-sync-rs
<pre>     Running tests/debounce_starvation.rs (target/x86_64-apple-darwin/release/deps/debounce_starvation-33619139f4c387e4)

running 1 test
test continuous_changes_starve_debounce ... FAILED

failures:

---- continuous_changes_starve_debounce stdout ----

thread &#x27;continuous_changes_starve_debounce&#x27; panicked at tests/debounce_starvation.rs:58:5:
File not synced during continuous change stream with throttle
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    continuous_changes_starve_debounce

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.68s

error: test failed, to rerun pass `--test debounce_starvation`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- git-sync-rs

---

Error logs: `aarch64-darwin`

git-sync-rs
<pre>     Running tests/debounce_starvation.rs (target/aarch64-apple-darwin/release/deps/debounce_starvation-e6b29607df0a3f38)

running 1 test
test continuous_changes_starve_debounce ... FAILED

failures:

---- continuous_changes_starve_debounce stdout ----

thread &#x27;continuous_changes_starve_debounce&#x27; panicked at tests/debounce_starvation.rs:58:5:
File not synced during continuous change stream with throttle
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    continuous_changes_starve_debounce

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.38s

error: test failed, to rerun pass `--test debounce_starvation`</pre>
