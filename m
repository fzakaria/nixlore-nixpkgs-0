From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Fri, 01 Aug 2025 18:23:37 +0000
Message-ID: <430180.rc2248591785@nixpkgs.nixlore.dev>
In-Reply-To: <430180.r3080168090@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.r3080168090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2248591785
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chow-phaser/package.nix b/pkgs/by-name/ch/chow-phaser/package.nix
> @@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = with lib; {
>      homepage = "https://github.com/jatinchowdhury18/ChowPhaser";
> -    description = "Phaser effect based loosely on the Schulte Compact Phasing 'A'";
> +    description = "Phaser effect based loosely on the Schulte Compact Phasing 'A";

Not a good one, since the final A is enclosed in single quotes in the repo description
