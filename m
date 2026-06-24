From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pimsync: 0.5.9 -> 0.5.10
Date: Wed, 24 Jun 2026 06:27:44 +0000
Message-ID: <533689.c4786491781@nixpkgs.nixlore.dev>
In-Reply-To: <533689@nixpkgs.nixlore.dev>
References: <533689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533689#issuecomment-4786491781
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test result: ok. 22 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.13s

     Running tests/test_unix_socket.rs (target/aarch64-apple-darwin/release/deps/test_unix_socket-0554250fd64ceca3)

running 1 test
test sync_vdir_to_xandikos_via_unix_socket ... FAILED

failures:

---- sync_vdir_to_xandikos_via_unix_socket stdout ----

thread 'sync_vdir_to_xandikos_via_unix_socket' (1690775) panicked at tests/test_unix_socket.rs:44:13:
xandikos did not create socket at /nix/var/nix/builds/nix-30288-2075367037/.tmp0uTQon/xandikos.sock within 2s
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    sync_vdir_to_xandikos_via_unix_socket

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.08s

error: test failed, to rerun pass `--test test_unix_socket`
lines 160-187/187 (END)


Is this normal? testing this first time on darwin
