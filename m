From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nono: 0.5.0 -> 0.35.0
Date: Wed, 15 Apr 2026 07:40:10 +0000
Message-ID: <509106.c4250148805@nixpkgs.nixlore.dev>
In-Reply-To: <509106@nixpkgs.nixlore.dev>
References: <509106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509106#issuecomment-4250148805
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509106`
Commit: [`d034fbc0c179ab02c2e643b8bcc63b7c3ef5d19b`](https://github.com/NixOS/nixpkgs/commit/d034fbc0c179ab02c2e643b8bcc63b7c3ef5d19b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d034fbc0c179ab02c2e643b8bcc63b7c3ef5d19b..pull/509106/head))
Merge: [`f61c28e252b8fe51f8fe86dc02832e3dabe6711a`](https://github.com/NixOS/nixpkgs/commit/f61c28e252b8fe51f8fe86dc02832e3dabe6711a)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/24441590824

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- nono

---

Error logs: `x86_64-darwin`

nono
<pre>  nono v0.35.0
nono: Sandbox initialization failed: Refusing to grant &#x27;/nix&#x27; (source: group:system_read_macos) because it overlaps protected nono state root &#x27;/nix/build/nix-5889-1299974859/.home/.nono&#x27;.

failures:
    allow_net_overrides_profile_external_proxy
    cli_flag_overrides_env_var
    env_nono_allow_comma_separated
    env_nono_block_net
    env_nono_block_net_accepts_true
    env_nono_network_profile
    env_nono_profile
    env_nono_upstream_bypass_comma_separated
    env_nono_upstream_proxy
    legacy_env_nono_net_block_still_works

test result: FAILED(B. 3 passed; 10 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.30s

error: test failed, to rerun pass `-p nono-cli --test env_vars`</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- nono

---

Error logs: `aarch64-darwin`

nono
<pre>  nono v0.35.0
nono: Sandbox initialization failed: Refusing to grant &#x27;/nix&#x27; (source: group:system_read_macos) because it overlaps protected nono state root &#x27;/nix/build/nix-16823-843634504/.home/.nono&#x27;.

failures:
    allow_net_overrides_profile_external_proxy
    cli_flag_overrides_env_var
    env_nono_allow_comma_separated
    env_nono_block_net
    env_nono_block_net_accepts_true
    env_nono_network_profile
    env_nono_profile
    env_nono_upstream_bypass_comma_separated
    env_nono_upstream_proxy
    legacy_env_nono_net_block_still_works

test result: FAILED(B. 3 passed; 10 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.04s

error: test failed, to rerun pass `-p nono-cli --test env_vars`</pre>
