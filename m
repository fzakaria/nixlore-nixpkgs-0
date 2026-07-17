From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] tree-sitter-grammars.tree-sitter-*: init various
Date: Fri, 17 Jul 2026 08:37:21 +0000
Message-ID: <540679.rc3601652378@nixpkgs.nixlore.dev>
In-Reply-To: <540679.rc3601618940@nixpkgs.nixlore.dev>
References: <540679@nixpkgs.nixlore.dev> <540679.rc3601618940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540679#discussion_r3601652378
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
> @@ -2353,6 +2622,21 @@
> [...]
>  
> +  rpmspec = {
> +    version = "0-unstable-2025-08-11";
> +    url = "gitlab:cryptomilk/tree-sitter-rpmspec";
> +    rev = "d0275cd1316d9b7a2e0fae028ce95a5a18741e1d";
> +    hash = "sha256-QHAcaZ5HbgoWpRDAau6IWPdBD2+WhBZVq9VDQRas5oU=";
> +    meta.license = lib.licenses.mit;
> +  };

> contains 2 directories with the same name modulo case sensitiveness

Hmm which one? I dont think I see any such directories in the repo.
