From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calver: New package
Date: Sat, 28 Nov 2026 06:38:47 +0000
Message-ID: <594457.c7235428861@nixpkgs.nixlore.dev>
In-Reply-To: <594457@nixpkgs.nixlore.dev>
References: <594457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594457#issuecomment-7235428861
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594457`
Commit: `7cb97b073676fa80183f4b468e65ed0865e3d7a9`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- calver

---

calver
<pre>test integration_tests::test_main_with_git_path_custom_format ... ok
test integration_tests::test_main_with_git_path_with_matching_tags ... ok
test integration_tests::test_main_with_git_path_tag_overflow ... ok
test integration_tests::test_main_with_git_path_valid_repo_no_tags ... ok

failures:

---- integration_tests::test_main_with_git_path_mixed_date_tags stdout ----

thread &#x27;integration_tests::test_main_with_git_path_mixed_date_tags&#x27; (2458) panicked at src/main.rs:941:9:
assertion failed: stdout.contains(&amp;expected_output)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    integration_tests::test_main_with_git_path_mixed_date_tags

test result: FAILED. 92 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--bin calver`</pre>
