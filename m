From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Tue, 14 Oct 2025 02:02:32 +0000
Message-ID: <442722.rc2427722187@nixpkgs.nixlore.dev>
In-Reply-To: <442722.rc2426170024@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.rc2426170024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2427722187
X-GitHub-Login: S0AndS0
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

Sure thing!...  But gonna be a _bit_, like a day or two, as I've got a device migration going at the moment x-)
