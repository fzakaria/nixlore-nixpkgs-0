From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerofs: 1.2.5 -> 1.2.7
Date: Sun, 21 Jun 2026 16:55:51 +0000
Message-ID: <533955.c4762659062@nixpkgs.nixlore.dev>
In-Reply-To: <533955@nixpkgs.nixlore.dev>
References: <533955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533955#issuecomment-4762659062
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533955`
Commit: [`26e9c7e46149ed425dacaabe6fdc87e946fec966`](https://github.com/NixOS/nixpkgs/commit/26e9c7e46149ed425dacaabe6fdc87e946fec966) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26e9c7e46149ed425dacaabe6fdc87e946fec966..pull/533955/head))
Merge: [`a4bd686a6e21fa02969051ab333486cbe97cfff0`](https://github.com/NixOS/nixpkgs/commit/a4bd686a6e21fa02969051ab333486cbe97cfff0)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27910117727

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533955-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yhrz3j4dcrdir2m6jvg8gd8p11gxspdi-zerofs-1.2.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533955-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2a2rqzal8s8fv11bqks7xk9p1f1l27yv-zerofs-1.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zerofs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zerofs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zerofs

---

zerofs
<pre>
---- zerofs_client_tests::dir_at_suite_create_rename_remove stdout ----

thread &#x27;zerofs_client_tests::dir_at_suite_create_rename_remove&#x27; (224287) panicked at src/zerofs_client_tests.rs:332:35:
called `Result::unwrap()` on an `Err` value: IsADirectory { path: &quot;/x/sub&quot; }

---- zerofs_client_tests::rename_remove_and_recursive_delete stdout ----

thread &#x27;zerofs_client_tests::rename_remove_and_recursive_delete&#x27; (224303) panicked at src/zerofs_client_tests.rs:408:5:
is a directory: /tree/sub

failures:
    zerofs_client_tests::connect_timeout_expires
    zerofs_client_tests::dir_at_suite_create_rename_remove
    zerofs_client_tests::rename_remove_and_recursive_delete

test result: FAILED. 250 passed; 3 failed; 0 ignored; 0 measured; 1 filtered out; finished in 2.52s

error: test failed, to rerun pass `--bin zerofs`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zerofs

---

zerofs
<pre>
---- zerofs_client_tests::dir_at_suite_create_rename_remove stdout ----

thread &#x27;zerofs_client_tests::dir_at_suite_create_rename_remove&#x27; (276490) panicked at src/zerofs_client_tests.rs:332:35:
called `Result::unwrap()` on an `Err` value: IsADirectory { path: &quot;/x/sub&quot; }

---- zerofs_client_tests::rename_remove_and_recursive_delete stdout ----

thread &#x27;zerofs_client_tests::rename_remove_and_recursive_delete&#x27; (276505) panicked at src/zerofs_client_tests.rs:408:5:
is a directory: /tree/sub

failures:
    zerofs_client_tests::connect_timeout_expires
    zerofs_client_tests::dir_at_suite_create_rename_remove
    zerofs_client_tests::rename_remove_and_recursive_delete

test result: FAILED. 250 passed; 3 failed; 0 ignored; 0 measured; 1 filtered out; finished in 1.67s

error: test failed, to rerun pass `--bin zerofs`</pre>
