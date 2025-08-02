From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:59:51 +0000
Message-ID: <430180.rc2249273953@nixpkgs.nixlore.dev>
In-Reply-To: <430180.rc2249268292@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.rc2249268292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249273953
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commit/package.nix b/pkgs/by-name/co/commit/package.nix
> @@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    description = "Commit message editor";
> +    description = "git commit message editor";

Also unnecessary change, cuz it'll fit for Mercurial as well
