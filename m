From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.35.0 -> 0.43.1
Date: Tue, 28 Apr 2026 15:01:04 +0000
Message-ID: <511814.c4336493373@nixpkgs.nixlore.dev>
In-Reply-To: <511814@nixpkgs.nixlore.dev>
References: <511814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511814#issuecomment-4336493373
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511814`
Commit: [`4f54ea2dc0882e9035e2a1d0c154bc06e0515312`](https://github.com/NixOS/nixpkgs/commit/4f54ea2dc0882e9035e2a1d0c154bc06e0515312) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f54ea2dc0882e9035e2a1d0c154bc06e0515312..pull/511814/head))
Merge: [`4f98a5ca144aa30b13c2305c6c22df90bcb92133`](https://github.com/NixOS/nixpkgs/commit/4f98a5ca144aa30b13c2305c6c22df90bcb92133)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/25058772712

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

Error logs: `x86_64-darwin`

nono
<pre>

---- environment_allow_vars_with_profile stdout ----

thread &#x27;environment_allow_vars_with_profile&#x27; (208197) panicked at crates/nono-cli/tests/env_vars.rs:293:5:
profile with environment.allow_vars should be accepted, stderr:
  nono v0.43.0
nono: Sandbox initialization failed: Refusing to grant &#x27;/nix&#x27; (source: group:system_read_macos) because it overlaps protected nono state root &#x27;/nix/build/nix-31365-1190329027/.home/.nono&#x27;.

failures:
    environment_allow_vars_bare_star
    environment_allow_vars_default_allows_all
    environment_allow_vars_prefix_patterns
    environment_allow_vars_with_profile

test result: FAILED. 3 passed; 4 failed; 0 ignored; 0 measured; 10 filtered out; finished in 0.25s

error: test failed, to rerun pass `-p nono-cli --test env_vars`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

Error logs: `aarch64-darwin`

nono
<pre>

---- environment_allow_vars_with_profile stdout ----

thread &#x27;environment_allow_vars_with_profile&#x27; (88803) panicked at crates/nono-cli/tests/env_vars.rs:293:5:
profile with environment.allow_vars should be accepted, stderr:
  nono v0.43.0
nono: Sandbox initialization failed: Refusing to grant &#x27;/nix&#x27; (source: group:system_read_macos) because it overlaps protected nono state root &#x27;/nix/build/nix-5053-3581249236/.home/.nono&#x27;.

failures:
    environment_allow_vars_bare_star
    environment_allow_vars_default_allows_all
    environment_allow_vars_prefix_patterns
    environment_allow_vars_with_profile

test result: FAILED. 3 passed; 4 failed; 0 ignored; 0 measured; 10 filtered out; finished in 0.07s

error: test failed, to rerun pass `-p nono-cli --test env_vars`</pre>
