From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: add withVimKeys
Date: Thu, 18 Dec 2025 21:35:03 +0000
Message-ID: <471886.rc2632720758@nixpkgs.nixlore.dev>
In-Reply-To: <471886.patch.b6581cc7e458@nixpkgs.nixlore.dev>
References: <471886@nixpkgs.nixlore.dev> <471886.patch.b6581cc7e458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471886#discussion_r2632720758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htop/package.nix b/pkgs/by-name/ht/htop/package.nix
> @@ -72,16 +80,19 @@ stdenv.mkDerivation rec {
> [...]
> +    description =
> +      "Interactive process viewer" + lib.optionalString withVimKeys ", with vim-style keybindings";
> +    homepage =
> +      if withVimKeys then "https://aur.archlinux.org/packages/htop-vim" else "https://htop.dev";
>      license = lib.licenses.gpl2Only;
>      platforms = lib.platforms.all;
>      maintainers = with lib.maintainers; [
>        rob

We can probably drop rob, he is not very active in nix in the last year.
