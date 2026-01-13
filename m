From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luarocks-packages.csv: constrain several packages to lua 5.1 version
Date: Tue, 13 Jan 2026 14:23:01 +0000
Message-ID: <479690.rc2686649915@nixpkgs.nixlore.dev>
In-Reply-To: <479690.patch.8a6aa37b5fa3@nixpkgs.nixlore.dev>
References: <479690@nixpkgs.nixlore.dev> <479690.patch.8a6aa37b5fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479690#discussion_r2686649915
X-GitHub-Login: khaneliman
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

Been having to manually strip some stuff like this out and the urls that get changed to `http` from `https`. Haven't looked into why it does that.
