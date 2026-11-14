From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.28.0 -> 1.29.0
Date: Sat, 14 Nov 2026 20:18:26 +0000
Message-ID: <587740.rc4575488935@nixpkgs.nixlore.dev>
In-Reply-To: <587740.patch.353a9b5cff35@nixpkgs.nixlore.dev>
References: <587740@nixpkgs.nixlore.dev> <587740.patch.353a9b5cff35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587740#discussion_r4575488935
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
> @@ -24,29 +24,28 @@ let
> [...]
> +  cargoHash = "sha256-mJOPX08G+s6V/6NFwQxRuXTDIDiANE33lqve5uptBTQ=";
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs)
>        pname
>        version
>        src
> -      patches

Oh it's this line.
