From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Mon, 13 Oct 2025 12:15:03 +0000
Message-ID: <442722.rc2426170024@nixpkgs.nixlore.dev>
In-Reply-To: <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2426170024
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1025,6 +1027,95 @@ optionalAttrs allowAliases aliases
> [...]
> +
> +              rawVim = mkOptionType {
> +                name = "rawVim";
> +                description = "raw vim";
> +                check = isVimType "raw";
> +              };
> +
> +              vimOr = other: either other rawVim;

This is neither tested, documented nor obvious from the naming. Could you at least add it to the test?
