From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semtools: 1.2.0 -> 3.0.0
Date: Sat, 11 Oct 2025 00:14:00 +0000
Message-ID: <450848.c3392635840@nixpkgs.nixlore.dev>
In-Reply-To: <450848@nixpkgs.nixlore.dev>
References: <450848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450848#issuecomment-3392635840
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: test failed, to rerun pass `--lib`
error: Cannot build '/nix/store/1xhsrkbq09vf9gxnvbhmsi6x4dln8il5-semtools-1.3.1.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/6i104l2lgm6hbmj6rdmcdfa12hznlfwz-semtools-1.3.1
       Last 25 log lines:
       > test workspace::tests::test_workspace_active_no_workspace ... ok
       > test workspace::tests::test_workspace_config_default ... ok
       > test workspace::tests::test_workspace_config_path ... ok
       > test workspace::tests::test_workspace_config_serialization ... ok
       > test workspace::tests::test_workspace_open_with_defaults ... ok
       > test workspace::tests::test_workspace_root_path ... ok
       > test workspace::tests::test_workspace_save_and_open ... FAILED
       > test workspace::tests::test_workspace_set_and_get_active ... ok
       > test workspace::store::tests::test_upsert_replaces_existing ... ok
       >
       > failures:
       >
       > ---- workspace::tests::test_workspace_save_and_open stdout ----
       >
       > thread 'workspace::tests::test_workspace_save_and_open' panicked at src/workspace/mod.rs:225:26:
       > Failed to save workspace: Permission denied (os error 13)
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     workspace::tests::test_workspace_save_and_open
       >
       > test result: FAILED. 15 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s
       >
       > error: test failed, to rerun pass `--lib`
