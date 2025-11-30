From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Sun, 30 Nov 2025 16:34:28 +0000
Message-ID: <461756.rc2574123353@nixpkgs.nixlore.dev>
In-Reply-To: <461756.r3521691464@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev> <461756.r3521691464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2574123353
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nim-unwrapped/package.nix b/pkgs/by-name/ni/nim-unwrapped/package.nix
> @@ -84,7 +84,7 @@ in
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "nim-unwrapped";
> -  version = "2.2.4";
> +  version = "2.2.6";

`nim: 2.2.4 -> 2.2.6` should be its own commit, and you also need to update the FOD hash below it. (Set the hash to `""`, rebuild, get the hash from the error.)
