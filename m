From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.23.2 -> 1.24.2
Date: Wed, 14 Oct 2026 20:25:59 +0000
Message-ID: <574084.c6177691199@nixpkgs.nixlore.dev>
In-Reply-To: <574084@nixpkgs.nixlore.dev>
References: <574084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574084#issuecomment-6177691199
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed test extract from the above failed build logs:

```
  zed-editor>     running 1 test
  zed-editor>     test watcher_debug::tests::tabs_separate_rows_and_keep_footer_visible ... FAILED
  zed-editor> 
  zed-editor>     failures:
  zed-editor> 
  zed-editor>     failures:
  zed-editor>         watcher_debug::tests::tabs_separate_rows_and_keep_footer_visible
  zed-editor> 
  zed-editor>     test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 92 filtered out; finished in 0.02s
  zed-editor>     
  zed-editor>   stderr ---
  zed-editor> 
  zed-editor>     thread 'watcher_debug::tests::tabs_separate_rows_and_keep_footer_visible' (37365) panicked at crates/zed/src/watcher_debug.rs:779:60:
  zed-editor>     called `Option::unwrap()` on a `None` value
  zed-editor>     note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
