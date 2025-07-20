From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: 2.37.0 -> 2.37.1
Date: Sun, 20 Jul 2025 18:49:19 +0000
Message-ID: <426970.c3094702990@nixpkgs.nixlore.dev>
In-Reply-To: <426970@nixpkgs.nixlore.dev>
References: <426970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426970#issuecomment-3094702990
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426970`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16402874126

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426970-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/cayixg88lflclgcwjlc21bih648in6ff-direnv-2.37.1 \
  /nix/store/xvlg88x9d60zjsz2qvbaczk32k0mbqdh-mise-2025.7.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426970-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/8dfqhbnfc65fv4rxpjp2knvsc0c2h7f7-direnv-2.37.1 \
  /nix/store/gw13fkwldyws94wl5wa5mxn1xarzyfgr-mise-2025.7.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426970-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/sl2ay9dwylk2nvyxsg2kpcclhahgzhnb-direnv-2.37.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426970-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/2yxm2j7kwmjvvjph8x2mmfhmzhaj1y5c-direnv-2.37.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- direnv
- mise

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- direnv
- mise

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mise

  :white_check_mark: 1 package built:

- direnv

---

Error logs: `x86_64-darwin`

mise
<pre>
---- toolset::tool_version_list::tests::test_tool_version_list stdout ----

thread 'toolset::tool_version_list::tests::test_tool_version_list' panicked at /private/tmp/nix-build-rustc-1.88.0.drv-0/rustc-1.88.0-src/library/std/src/sync/lazy_lock.rs:209:19:
Once instance has previously been poisoned

failures:
    task::task_script_parser::tests::test_task_nested_template
    task::task_script_parser::tests::test_task_parse_arg
    task::task_script_parser::tests::test_task_parse_arg_var
    task::task_script_parser::tests::test_task_parse_flag
    task::task_script_parser::tests::test_task_parse_multi_use_arg
    task::task_script_parser::tests::test_task_parse_option
    task::tests::test_from_path
    toolset::tool_version_list::tests::test_tool_version_list

test result: FAILED. 195 passed; 8 failed; 0 ignored; 0 measured; 3 filtered out; finished in 0.94s

error: test failed, to rerun pass `--bin mise`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mise

  :white_check_mark: 1 package built:

- direnv

---

Error logs: `aarch64-darwin`

mise
<pre>
thread 'toolset::tool_version_list::tests::test_tool_version_list' panicked at /private/tmp/nix-build-rustc-1.88.0.drv-0/rustc-1.88.0-src/library/std/src/sync/lazy_lock.rs:209:19:
Once instance has previously been poisoned

failures:
    task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_with_cache
    task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache
    task::task_script_parser::tests::test_task_nested_template
    task::task_script_parser::tests::test_task_parse_arg
    task::task_script_parser::tests::test_task_parse_arg_var
    task::task_script_parser::tests::test_task_parse_flag
    task::task_script_parser::tests::test_task_parse_multi_use_arg
    task::task_script_parser::tests::test_task_parse_option
    task::tests::test_from_path
    toolset::tool_version_list::tests::test_tool_version_list

test result: FAILED. 195 passed; 10 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.15s

error: test failed, to rerun pass `--bin mise`</pre>
