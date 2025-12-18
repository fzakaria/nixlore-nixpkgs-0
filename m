From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tree-sitter-grammars: Start specifying maintainers?
Date: Thu, 18 Dec 2025 04:24:44 +0000
Message-ID: <471795.c3668303442@nixpkgs.nixlore.dev>
In-Reply-To: <471795@nixpkgs.nixlore.dev>
References: <471795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471795#issuecomment-3668303442
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for specifying this is baked into the recent refactor. Additional attrs pass through to `mkDerivation` for any [build behaviour that requires customisation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/parsing/tree-sitter/grammars/README.md#modifying-build-behaviour), including `meta.maintainers`.

So yes, from the technical front you can do this. If it's of value though I'll leave to the current maintainers to decide.
