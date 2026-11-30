From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tree-sitter-grammars: deduplicate shared grammar sources
Date: Mon, 30 Nov 2026 22:31:42 +0000
Message-ID: <590959.rc4746447484@nixpkgs.nixlore.dev>
In-Reply-To: <590959.rc4646478476@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev> <590959.rc4646478476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959#discussion_r4746447484
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/grammars/default.nix b/pkgs/by-name/tr/tree-sitter/grammars/default.nix
> @@ -13,14 +13,16 @@ let
> [...]
> -    inherit
> -      lib
> -      fetchpatch
> -      fetchFromGitLab
> -      stdenv
> -      ;
> -  };
> +  grammar-sources = lib.fix (

@RossSmyth is this something that still needs to be resolved?
