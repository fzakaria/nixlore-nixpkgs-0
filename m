From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: enable wasm build support for `webUISupport`
Date: Sun, 22 Nov 2026 04:10:17 +0000
Message-ID: <591571.c7074018276@nixpkgs.nixlore.dev>
In-Reply-To: <591571@nixpkgs.nixlore.dev>
References: <591571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591571#issuecomment-7074018276
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is pkgsCross.wasi32.buildPackages.tree-sitter effectively building the tree-sitter package in a wasm environment?

No, it is constructing an environment so that it can build tree-sitter grammars for wasm.

This is how we build the grammars in-tree targetting warm. You can see the exact things that are done here https://github.com/NixOS/nixpkgs/pull/534687/changes
