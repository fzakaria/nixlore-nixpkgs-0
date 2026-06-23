From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: support building grammars to WebAssembly
Date: Tue, 23 Jun 2026 19:33:36 +0000
Message-ID: <534687.c4782766396@nixpkgs.nixlore.dev>
In-Reply-To: <534687@nixpkgs.nixlore.dev>
References: <534687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534687#issuecomment-4782766396
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #521961 is broader: it fixes the installed `tree-sitter` CLI / `webUISupport` path, where users run `tree-sitter build --wasm` outside stdenv. That needs a wrapper around `$out/bin/tree-sitter` so `TREE_SITTER_WASI_SDK_PATH` and linker PATH are present at runtime.

That sounds right. Does that solution make sense and would it also make sense to use that approach here?

---

Also just going to reference #415851 given that this new feature doesn't support that. Hopefully we can update that last remaining grammar and remove support entirely.
