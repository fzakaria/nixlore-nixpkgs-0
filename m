From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: 1.22.3 -> 1.22.4
Date: Tue, 06 Jan 2026 21:46:50 +0000
Message-ID: <477309.rc2666398544@nixpkgs.nixlore.dev>
In-Reply-To: <477309.rc2663243442@nixpkgs.nixlore.dev>
References: <477309@nixpkgs.nixlore.dev> <477309.rc2663243442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477309#discussion_r2666398544
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/ed/package.nix b/pkgs/by-name/ed/ed/package.nix
> @@ -31,8 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    strictDeps = true;
>  
> -  # https://github.com/NixOS/nixpkgs/pull/471828
> -  doCheck = !stdenv.buildPlatform.isDarwin;
> +  doCheck = true;

Tested on aarch64-darwin; ed builds and works!
