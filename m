From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.32.0 -> 0.33.0
Date: Thu, 04 Sep 2025 07:14:59 +0000
Message-ID: <440071.c3252252599@nixpkgs.nixlore.dev>
In-Reply-To: <440071@nixpkgs.nixlore.dev>
References: <440071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440071#issuecomment-3252252599
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440071`
Commit: `f5ce6bbea8592084f873914d46cb3a5dacec2374`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lazyjj

  :white_check_mark: 3 packages built:

- ctags-lsp
- jj-fzf
- jujutsu

---

Error logs: `x86_64-linux`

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

test result: FAILED. 0 passed; 23 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `--bin lazyjj`</pre>
