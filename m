From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyser: should export bin/rust-analyzer-proc-macro-srv
Date: Sun, 02 Aug 2026 00:23:54 +0000
Message-ID: <548257.c5154170711@nixpkgs.nixlore.dev>
In-Reply-To: <548257@nixpkgs.nixlore.dev>
References: <548257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548257#issuecomment-5154170711
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I haven't run into this issue with `rustup` & (`helix` | VSCode), even though `rustup` does not expose `rust-analyzer-proc-macro-srv` either.

Just tested it with `helix` and (`rustc` + `cargo` + `clippy` + `rust-analyzer`) instead of `rustup`, and it still does not seem to be an issue.

In both cases I can see a `rust-analyzer-proc-macro-srv` subprocess of `rust-analyzer` subprocess of `hx` in `htop`.

Maybe that's an upstream issue with the `nvim` integration? I'm not sure if `rust-analyzer-proc-macro-srv` is supposed to be called directly. (Maybe it is, and we should just fix this in `nixpkgs`.)
