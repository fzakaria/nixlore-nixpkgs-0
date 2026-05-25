From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter-parsers: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 16:09:06 +0000
Message-ID: <524049.rc3299074783@nixpkgs.nixlore.dev>
In-Reply-To: <524049.patch.8ee15adfece7@nixpkgs.nixlore.dev>
References: <524049@nixpkgs.nixlore.dev> <524049.patch.8ee15adfece7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524049#discussion_r3299074783
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
> @@ -30,14 +30,16 @@ stdenv.mkDerivation (
>        tree-sitter
>      ];

Shouldn't there be a `__structuredAttrs = true;` somewhere?
