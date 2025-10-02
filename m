From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[25.05]_jujutsu:_0.29.0_=E2=86=92_0.33.0?=
Date: Thu, 02 Oct 2025 09:33:22 +0000
Message-ID: <447715.c3360142170@nixpkgs.nixlore.dev>
In-Reply-To: <447715@nixpkgs.nixlore.dev>
References: <447715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447715#issuecomment-3360142170
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447715`
Commit: `037575b3aef8b4ba4623c0e7a189978b46d899f4`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- lazyjj

  :white_check_mark: 3 packages built:

- ctags-lsp
- jj-fzf
- jujutsu

---

Error logs: `aarch64-darwin`

lazyjj
<pre>    commander::jj::tests::create_bookmark_commit
    commander::jj::tests::delete_bookmark
    commander::jj::tests::forget_bookmark
    commander::jj::tests::rename_bookmark
    commander::jj::tests::run_abandon
    commander::jj::tests::run_describe
    commander::jj::tests::run_edit
    commander::jj::tests::run_new
    commander::jj::tests::set_bookmark_commit
    commander::log::tests::check_revision_immutable
    commander::log::tests::get_bookmark_head
    commander::log::tests::get_commit_parent
    commander::log::tests::get_commit_show
    commander::log::tests::get_head_latest
    commander::log::tests::get_log
    commander::tests::test_repo

test result: FAILED(B. 0 passed; 23 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.13s

error: test failed, to rerun pass `--bin lazyjj`</pre>
