From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.15.10 -> 0.18.8
Date: Sun, 11 Jan 2026 09:55:55 +0000
Message-ID: <473706.c3734337124@nixpkgs.nixlore.dev>
In-Reply-To: <473706@nixpkgs.nixlore.dev>
References: <473706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473706#issuecomment-3734337124
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473706`
Commit: [`7f01c812fa3fce18ff9789508df95ff8e3b1f286`](https://github.com/NixOS/nixpkgs/commit/7f01c812fa3fce18ff9789508df95ff8e3b1f286) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f01c812fa3fce18ff9789508df95ff8e3b1f286..pull/473706/head))
Merge: [`7cae34d162b66a02969c0c52d644236d57bf971c`](https://github.com/NixOS/nixpkgs/commit/7cae34d162b66a02969c0c52d644236d57bf971c)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/20892206487

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473706-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/py693n09cml0mmw4lsdd33sxkksfqrvh-gitbutler-0.18.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473706-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/7imaynxhx1f4952idy51i0pnqykkxbn1-gitbutler-0.18.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitbutler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitbutler

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gitbutler

---

Error logs: `x86_64-darwin`

gitbutler
<pre>
thread &#x27;tests::test_is_network_error_with_connection_error&#x27; (505755) panicked at /nix/build/nix-33499-582474685/gitbutler-0.18.3-vendor/reqwest-0.12.27/src/blocking/client.rs:1523:5:
event loop thread panicked

---- tests::test_is_network_error_with_reqwest_timeout stdout ----

thread &#x27;reqwest-internal-sync-runtime&#x27; (505758) panicked at /nix/build/nix-33499-582474685/gitbutler-0.18.3-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

thread &#x27;tests::test_is_network_error_with_reqwest_timeout&#x27; (505756) panicked at /nix/build/nix-33499-582474685/gitbutler-0.18.3-vendor/reqwest-0.12.27/src/blocking/client.rs:1523:5:
event loop thread panicked

failures:
    tests::test_is_network_error_with_connection_error
    tests::test_is_network_error_with_reqwest_timeout

test result: FAILED(B. 2 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p but-github --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gitbutler

---

Error logs: `aarch64-darwin`

gitbutler
<pre>
thread &#x27;tests::test_is_network_error_with_reqwest_timeout&#x27; (283214) panicked at /nix/build/nix-10024-946324040/gitbutler-0.18.3-vendor/reqwest-0.12.27/src/blocking/client.rs:1523:5:
event loop thread panicked

---- tests::test_is_network_error_with_connection_error stdout ----

thread &#x27;reqwest-internal-sync-runtime&#x27; (283216) panicked at /nix/build/nix-10024-946324040/gitbutler-0.18.3-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

thread &#x27;tests::test_is_network_error_with_connection_error&#x27; (283213) panicked at /nix/build/nix-10024-946324040/gitbutler-0.18.3-vendor/reqwest-0.12.27/src/blocking/client.rs:1523:5:
event loop thread panicked

failures:
    tests::test_is_network_error_with_connection_error
    tests::test_is_network_error_with_reqwest_timeout

test result: FAILED(B. 2 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `-p but-github --lib`</pre>
