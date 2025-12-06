From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.vadimcn.vscode-lldb:_1.11.4_?= =?utf-8?q?=E2=86=92_1.12.0?=
Date: Sat, 06 Dec 2025 00:08:20 +0000
Message-ID: <468237.c3619006525@nixpkgs.nixlore.dev>
In-Reply-To: <468237@nixpkgs.nixlore.dev>
References: <468237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468237#issuecomment-3619006525
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vscode is missing `codelldb-launch` & calling `codelldb --port <port>` from neovim-dap results in the ff. error
```
thread 'main' (98279) panicked at src/codelldb/bin/main.rs:56:49:
called `Result::unwrap()` on an `Err` value: "\"/opt/lldb/lib/liblldb.so: cannot open shared object file: No such file or directory\""
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
