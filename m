From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: enable wasm build support for `webUISupport`
Date: Sun, 22 Nov 2026 03:21:27 +0000
Message-ID: <591571.c7073484421@nixpkgs.nixlore.dev>
In-Reply-To: <591571@nixpkgs.nixlore.dev>
References: <591571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591571#issuecomment-7073484421
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For building packages for wasm, the best supported way is to do it via `pkgsCross.wasi32.tree-sitter-grammars.tree-sitter-c`.

This should work right now. 

This PR should not be needed, and is not correct architecturally if it is as it should rely on `pkgCross` machinery rather than trying to make the current stdenv build for a different target.
