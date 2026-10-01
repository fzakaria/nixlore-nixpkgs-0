From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 3.6.3 -> 4.1.0, build from source
Date: Thu, 01 Oct 2026 15:16:41 +0000
Message-ID: <565131.c5934414064@nixpkgs.nixlore.dev>
In-Reply-To: <565131@nixpkgs.nixlore.dev>
References: <565131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565131#issuecomment-5934414064
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also creating a new project based off `http-rust` for example with `results/fermyon-spin-x86_64-linux/bin/spin new sometest -t http-rust` fails to build, due to:
> 
> ```
> ❯ cat sometest/spin.toml | grep wasm32-wasi
> source = "target/wasm32-wasi/release/sometest.wasm"
> command = "cargo build --target wasm32-wasi --release"
> ```
> 
> I guess it should do `--target wasm32-wasip1` depending on your rustc version, but that's on spin's side I guess.

I don't get it. Sorry, I'm not familiar with spin. Is spin auto-generating an old target name (with no p1)? Should I patch it, or just wait for upstream to fix it?
