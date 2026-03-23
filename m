From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: make LOVE games support darwin or fixed on darwin
Date: Mon, 23 Mar 2026 05:22:19 +0000
Message-ID: <501873.rc2972932532@nixpkgs.nixlore.dev>
In-Reply-To: <501873.rc2971121481@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev> <501873.rc2971121481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873#discussion_r2972932532
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
> @@ -70,15 +70,15 @@ stdenv.mkDerivation rec {
> [...]
>      runHook postInstall
>    '';
>  
>    meta = {
>      description = "Silly speed painting game";
>      mainProgram = "90secondportraits";
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.all;

In any case I think we are in agreement that this can be changed to love's platforms?
