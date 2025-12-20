From: "Juul-Mc-Goa" <Juul-Mc-Goa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: filter broken grammars
Date: Sat, 20 Dec 2025 11:10:10 +0000
Message-ID: <471954.c3677736716@nixpkgs.nixlore.dev>
In-Reply-To: <471954@nixpkgs.nixlore.dev>
References: <471954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471954#issuecomment-3677736716
X-GitHub-Login: Juul-Mc-Goa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a related subject, do somebody knows why a [(broken) 2016 version](https://github.com/NixOS/nixpkgs/blob/6969c9108fe11015ccab508df70a4be416c44cd0/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix#L557) of the razor grammar is used instead of a more recent one ?

Apparently neovim builds [the latest version](https://github.com/NixOS/nixpkgs/blob/fd07006f1d7f2212dca42af5bf3f0fc6f4980634/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix#L2484).
