From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: enable wasm build support for `webUISupport`
Date: Sun, 22 Nov 2026 03:41:38 +0000
Message-ID: <591571.c7073712914@nixpkgs.nixlore.dev>
In-Reply-To: <591571@nixpkgs.nixlore.dev>
References: <591571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591571#issuecomment-7073712914
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, the formulation for that would be `pkgsCross.wasi32.buildPackages.tree-sitter`

In theory regardless of being in-tree or not, that is how we should be supporting cross-compilation.
