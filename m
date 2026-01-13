From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks-packages.csv: constrain several packages to lua 5.1 version
Date: Tue, 13 Jan 2026 14:32:18 +0000
Message-ID: <479690.rc2686689539@nixpkgs.nixlore.dev>
In-Reply-To: <479690.rc2686649915@nixpkgs.nixlore.dev>
References: <479690@nixpkgs.nixlore.dev> <479690.rc2686649915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479690#discussion_r2686689539
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -952,7 +952,7 @@ final: prev: {
>  
>        meta = {
>          homepage = "https://github.com/mrcjkb/haskell-tools.nvim";
> -        description = "🦥 Supercharge your Haskell experience in neovim!";
> +        description = " 🦥 Supercharge your Haskell experience in neovim!";

urls are taken from the rockspec, for instance xml2lua uses a http:// url : https://luarocks.org/manifests/manoelcampos/xml2lua-1.6-2.rockspec . I dont think we have to overrule the rockspec. As for the spaces I will do it manually this time but I can patch luarocks-nix to change this.
