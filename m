From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mise: 2026.2.1 -> 2026.2.7, cleanup
Date: Sun, 08 Feb 2026 03:41:16 +0000
Message-ID: <488179.c3866059041@nixpkgs.nixlore.dev>
In-Reply-To: <488179@nixpkgs.nixlore.dev>
References: <488179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488179#issuecomment-3866059041
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488179`
Commit: [`7c37dbbcb52f029ea3d682dedd668bd98feaede8`](https://github.com/NixOS/nixpkgs/commit/7c37dbbcb52f029ea3d682dedd668bd98feaede8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c37dbbcb52f029ea3d682dedd668bd98feaede8..pull/488179/head))
Merge: [`8c60d8b436296782bb62e77dcc36ab21ea5329f5`](https://github.com/NixOS/nixpkgs/commit/8c60d8b436296782bb62e77dcc36ab21ea5329f5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21790714191

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488179-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9pkhkifxq8pwp8r20zrjaf6a0vliyxk5-mise-2026.2.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488179-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sbqwddv69j2a9lq90w5dkknm3557in9d-mise-2026.2.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488179-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ncis9xlxcszwrsmc97g50q823bx51sas-mise-2026.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mise

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mise

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mise

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mise

---

Error logs: `aarch64-darwin`

mise
<pre>
thread &#x27;&lt;unnamed&gt;&#x27; (245159) panicked at /nix/build/nix-22769-462520491/mise-2026.2.6-vendor/mockito-1.7.2/src/server.rs:338:56:
called `Result::unwrap()` on an `Err` value: Error { kind: ServerFailure, context: Some(&quot;Operation not permitted (os error 1)&quot;) }

---- task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache stdout ----

thread &#x27;&lt;unnamed&gt;&#x27; (245161) panicked at /nix/build/nix-22769-462520491/mise-2026.2.6-vendor/mockito-1.7.2/src/server.rs:338:56:
called `Result::unwrap()` on an `Err` value: Error { kind: ServerFailure, context: Some(&quot;Operation not permitted (os error 1)&quot;) }

thread &#x27;task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache&#x27; (245160) panicked at /nix/build/nix-22769-462520491/mise-2026.2.6-vendor/mockito-1.7.2/src/server.rs:220:39:
called `Result::unwrap()` on an `Err` value: Error { kind: ServerFailure, context: Some(&quot;the server is not running (context: receiving on a closed channel)&quot;) }

failures:
    task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_with_cache
    task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache

test result: FAILED. 443 passed; 2 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.40s

error: test failed, to rerun pass `--bin mise`</pre>
