From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: enable wasm build support for `webUISupport`
Date: Sun, 22 Nov 2026 04:03:08 +0000
Message-ID: <591571.c7073947856@nixpkgs.nixlore.dev>
In-Reply-To: <591571@nixpkgs.nixlore.dev>
References: <591571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591571#issuecomment-7073947856
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see, the formulation for that would be `pkgsCross.wasi32.buildPackages.tree-sitter`
> 
> In theory regardless of being in-tree or not, that is how we should be supporting cross-compilation.

Can you clarify then, using that, how I should go about using the CLI to build a local tree-sitter grammar to wasm? Is `pkgsCross.wasi32.buildPackages.tree-sitter` effectively building the tree-sitter package in a wasm environment? Does that allow for the tree-sitter program to then build other programs into wasm automatically?
