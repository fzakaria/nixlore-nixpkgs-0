From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parseable: 2.4.0 -> 2.5.1
Date: Tue, 09 Dec 2025 16:05:09 +0000
Message-ID: <460658.c3633046046@nixpkgs.nixlore.dev>
In-Reply-To: <460658@nixpkgs.nixlore.dev>
References: <460658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460658#issuecomment-3633046046
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460658`
Commit: [`1ecd0871dbd0e2d508678a29758265b18a0b165b`](https://github.com/NixOS/nixpkgs/commit/1ecd0871dbd0e2d508678a29758265b18a0b165b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ecd0871dbd0e2d508678a29758265b18a0b165b..pull/460658/head))
Merge: [`404239079743cf8e1c7e5c4bb820237b79908207`](https://github.com/NixOS/nixpkgs/commit/404239079743cf8e1c7e5c4bb820237b79908207)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20068328903

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460658-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/y9b4krwiaz2visy8c7h83pa0qk7vmzks-parseable-2.5.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460658-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/ib520djpcl5b19brjkcpb06f9dfyb9cv-parseable-2.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- parseable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- parseable

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- parseable

---

Error logs: `x86_64-darwin`

parseable
<pre>assertion `left == right` failed
  left: &quot;abc123.date=2023-10-01.hour=12.minute=30.key1=value1.key2=value2.iad20-fj926-5293f922-7416-424d-846a-42a0223b56e3-BAE46DD50149local.data.arrows&quot;
 right: &quot;abc123.date=2023-10-01.hour=12.minute=30.key1=value1.key2=value2.iad20-fj926-5293f922-7416-424d-846a-42a0223b56e3-BAE46DD50149.local.data.arrows&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- parseable::streams::tests::generate_correct_path_with_current_time_and_no_custom_partitioning stdout ----

thread &#x27;parseable::streams::tests::generate_correct_path_with_current_time_and_no_custom_partitioning&#x27; (200054) panicked at src/parseable/streams.rs:1250:9:
assertion `left == right` failed
  left: &quot;abc123.date=2023-10-01.hour=12.minute=30.iad20-fj926-5293f922-7416-424d-846a-42a0223b56e3-BAE46DD50149local.data.arrows&quot;
 right: &quot;abc123.date=2023-10-01.hour=12.minute=30.iad20-fj926-5293f922-7416-424d-846a-42a0223b56e3-BAE46DD50149.local.data.arrows&quot;

failures:
    parseable::streams::tests::generate_correct_path_with_current_time_and_custom_partitioning
    parseable::streams::tests::generate_correct_path_with_current_time_and_no_custom_partitioning

test result: FAILED. 198 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 60.13s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- parseable

---

Error logs: `aarch64-darwin`

parseable
<pre>assertion `left == right` failed
  left: &quot;abc123.date=2023-10-01.hour=12.minute=30.key1=value1.key2=value2.sat12-dp147-f32400ab-adf9-468b-834b-9102c71c00a0-2A4918673633local.data.arrows&quot;
 right: &quot;abc123.date=2023-10-01.hour=12.minute=30.key1=value1.key2=value2.sat12-dp147-f32400ab-adf9-468b-834b-9102c71c00a0-2A4918673633.local.data.arrows&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- parseable::streams::tests::generate_correct_path_with_current_time_and_no_custom_partitioning stdout ----

thread &#x27;parseable::streams::tests::generate_correct_path_with_current_time_and_no_custom_partitioning&#x27; (134073) panicked at src/parseable/streams.rs:1250:9:
assertion `left == right` failed
  left: &quot;abc123.date=2023-10-01.hour=12.minute=30.sat12-dp147-f32400ab-adf9-468b-834b-9102c71c00a0-2A4918673633local.data.arrows&quot;
 right: &quot;abc123.date=2023-10-01.hour=12.minute=30.sat12-dp147-f32400ab-adf9-468b-834b-9102c71c00a0-2A4918673633.local.data.arrows&quot;

failures:
    parseable::streams::tests::generate_correct_path_with_current_time_and_custom_partitioning
    parseable::streams::tests::generate_correct_path_with_current_time_and_no_custom_partitioning

test result: FAILED. 198 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 60.05s

error: test failed, to rerun pass `--lib`</pre>
