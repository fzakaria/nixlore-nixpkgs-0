From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyser: should export bin/rust-analyzer-proc-macro-srv
Date: Sun, 02 Aug 2026 15:16:52 +0000
Message-ID: <548257.c5158807895@nixpkgs.nixlore.dev>
In-Reply-To: <548257@nixpkgs.nixlore.dev>
References: <548257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548257#issuecomment-5158807895
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, Arch Linux does not expose `rust-analyzer-proc-macro-srv` in `bin/`

Here's a part of the list of files their packages for Rust provide (package name on the left, file path on the right)

Rustup:
```
rustup usr/bin/cargo
rustup usr/bin/rustc
rustup usr/bin/rustup
rustup usr/lib/rustup/bin/rust-analyzer
```

Arch's rust toolchain:
```
rust usr/bin/cargo
rust usr/bin/rustc
rust usr/lib/rust-analyzer-proc-macro-srv
rust-analyzer usr/bin/rust-analyzer
```
