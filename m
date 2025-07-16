From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: autotools-language-server
Date: Wed, 16 Jul 2025 19:38:50 +0000
Message-ID: <425798.c3080032746@nixpkgs.nixlore.dev>
In-Reply-To: <425798@nixpkgs.nixlore.dev>
References: <425798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425798#issuecomment-3080032746
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, this is considered an evaluation failure, not a build failure. 2ndly, the upstream issue that is the source for this issue is well documented:

https://github.com/NixOS/nixpkgs/blob/4ee1354ae6ae144d43f60e062387450f56eb3e82/pkgs/development/python-modules/lsp-tree-sitter/default.nix#L48-L49

Linking to:

- https://github.com/neomutt/lsp-tree-sitter/issues/4

Meaning there's nothing I can do about it, but I will follow this issue ^.
