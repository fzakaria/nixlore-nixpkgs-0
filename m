From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse3: define alias on Darwin
Date: Thu, 12 Mar 2026 09:11:37 +0000
Message-ID: <497429.rc2923247555@nixpkgs.nixlore.dev>
In-Reply-To: <497429.patch.d9c55812dd8c@nixpkgs.nixlore.dev>
References: <497429@nixpkgs.nixlore.dev> <497429.patch.d9c55812dd8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497429#discussion_r2923247555
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btfs/package.nix b/pkgs/by-name/bt/btfs/package.nix
> @@ -22,6 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-JuofC4TpbZ56qiUrHeoK607YHVbwqwLGMIdUpsTm9Ic=";
>    };
>  
> +  patches = [

You could use fetchpatch since you submitted this upstream.
