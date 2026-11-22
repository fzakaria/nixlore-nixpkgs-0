From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: enable wasm build support for `webUISupport`
Date: Sun, 22 Nov 2026 03:33:47 +0000
Message-ID: <591571.c7073619678@nixpkgs.nixlore.dev>
In-Reply-To: <591571@nixpkgs.nixlore.dev>
References: <591571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591571#issuecomment-7073619678
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For building packages for wasm, the best supported way is to do it via `pkgsCross.wasi32.tree-sitter-grammars.tree-sitter-c`.

I'm confused- how does relate to building local grammars with the CLI? The point is I have a grammar locally that I need to build with `tree-sitter build --wasm`, this (I think?) should be totally separate from the pre-defined grammars under `tree-sitter-grammars`.
