From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mprisence: 1.4.1 -> 1.4.2
Date: Wed, 11 Mar 2026 10:41:09 +0000
Message-ID: <498781.c4038249757@nixpkgs.nixlore.dev>
In-Reply-To: <498781@nixpkgs.nixlore.dev>
References: <498781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498781#issuecomment-4038249757
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498781`
Commit: [`18a12a2eac3e7720b9793bee56c9810ad80c3c1d`](https://github.com/NixOS/nixpkgs/commit/18a12a2eac3e7720b9793bee56c9810ad80c3c1d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18a12a2eac3e7720b9793bee56c9810ad80c3c1d..pull/498781/head))
Merge: [`5f2df62d5cd9a8e6e614b54659ce59769008ee2b`](https://github.com/NixOS/nixpkgs/commit/5f2df62d5cd9a8e6e614b54659ce59769008ee2b)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/22947681021

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mprisence

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mprisence

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mprisence

---

Error logs: `x86_64-darwin`

mprisence
<pre>test utils::tests::test_is_streaming_url ... ok
test config::tests::reload_waits_for_config_file_to_reappear ... ok

failures:

---- config::tests::template_details_wins_when_both_keys_exist_in_user_config stdout ----

thread &#x27;config::tests::template_details_wins_when_both_keys_exist_in_user_config&#x27; (79776) panicked at src/config/mod.rs:587:9:
assertion `left == right` failed
  left: &quot;{{{title}}}&quot;
 right: &quot;new override&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    config::tests::template_details_wins_when_both_keys_exist_in_user_config

test result: FAILED. 36 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.20s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mprisence
