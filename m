From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: Fix RiscV cross-compilation
Date: Tue, 14 Oct 2025 20:15:18 +0000
Message-ID: <451651.c3403462060@nixpkgs.nixlore.dev>
In-Reply-To: <451651@nixpkgs.nixlore.dev>
References: <451651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451651#issuecomment-3403462060
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would like to fix the cross-compile build of `stalwart-mail.webadmin` too but get:

```
       >    Compiling bumpalo v3.17.0
       > error[E0463]: can't find crate for `core`
       >   |
       >   = note: the `wasm32-unknown-unknown` target may not be installed
       >   = help: consider downloading the target with `rustup target add wasm32-unknown-unknown`
       >
       > For more information about this error, try `rustc --explain E0463`.
       > error: could not compile `cfg-if` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       > 2025-10-14T20:14:13.410106Z ERROR error
       > error from build pipeline
       >
       > Caused by:
       >     0: HTML build pipeline failed (1 errors), showing first
       >     1: error from asset pipeline
       >     2: running cargo build
       >     3: error during cargo build execution
       >     4: cargo call to executable 'cargo' with args: '["build", "--target=wasm32-unknown-unknown", "--manifest-path", "/build/source/Cargo.toml", "--release", "--offline", "--frozen"]' returned a bad status: exit status: 101
       > 2025-10-14T20:14:13.410530Z ERROR error from build pipeline
       For full logs, run:
         nix log /nix/store/m5m117cla31dr8k3qdwq4bkpzl6dvz6z-webadmin-riscv64-unknown-linux-gnu-0.1.32.drv
```
