From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nono: 0.5.0 -> 0.35.0
Date: Tue, 14 Apr 2026 18:21:52 +0000
Message-ID: <509106.c4246190007@nixpkgs.nixlore.dev>
In-Reply-To: <509106@nixpkgs.nixlore.dev>
References: <509106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509106#issuecomment-4246190007
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509106`
Commit: [`604f7ac9d34bcc57df43252d731a6e535a64954d`](https://github.com/NixOS/nixpkgs/commit/604f7ac9d34bcc57df43252d731a6e535a64954d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/604f7ac9d34bcc57df43252d731a6e535a64954d..pull/509106/head))
Merge: [`10f081d584b48f353e9138ab79badf26391e642a`](https://github.com/NixOS/nixpkgs/commit/10f081d584b48f353e9138ab79badf26391e642a)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/24414420896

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
nono: Sandbox initialization failed: Refusing to grant &#x27;/nix&#x27; (source: group:system_read_macos) because it overlaps protected nono state root &#x27;/nix/build/nix-4479-2884908764/.home/.nono&#x27;.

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

test result: FAILED(B. 3 passed; 10 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.29s

error: test failed, to rerun pass `-p nono-cli --test env_vars`</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- nono

---

Error logs: `aarch64-darwin`

nono
<pre>  nono v0.35.0
nono: Sandbox initialization failed: Refusing to grant &#x27;/nix&#x27; (source: group:system_read_macos) because it overlaps protected nono state root &#x27;/nix/build/nix-5132-2273564817/.home/.nono&#x27;.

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

test result: FAILED(B. 3 passed; 10 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.05s

error: test failed, to rerun pass `-p nono-cli --test env_vars`</pre>
