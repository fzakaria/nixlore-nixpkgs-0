From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: 0.9.102 -> 0.9.103
Date: Fri, 05 Sep 2025 10:45:49 +0000
Message-ID: <439564.c3257916591@nixpkgs.nixlore.dev>
In-Reply-To: <439564@nixpkgs.nixlore.dev>
References: <439564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439564#issuecomment-3257916591
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439564`
Commit: `577c01f51cc39d956a9f31beaa8bb005f61c2e68`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lazyjj

  :white_check_mark: 20 packages built:

- air-formatter
- cargo-nextest
- castor
- ctags-lsp
- egglog
- eureka-ideas
- gurk-rs
- jj-fzf
- jujutsu
- lua51Packages.lux-lua
- luaPackages.lux-lua (lua52Packages.lux-lua)
- lua53Packages.lux-lua
- lua54Packages.lux-lua
- luajitPackages.lux-lua
- python-launcher
- restate
- tattoy
- termusic
- tests.rust-hooks.cargoNextestHook
- the-way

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

test result: FAILED. 0 passed; 23 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.07s

error: test failed, to rerun pass `--bin lazyjj`</pre>
