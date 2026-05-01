From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [25.11] fluxcd: 2.7.5 -> 2.8.6
Date: Fri, 01 May 2026 23:45:04 +0000
Message-ID: <515651.rc3175609443@nixpkgs.nixlore.dev>
In-Reply-To: <515651.patch.ecde868ccbef@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev> <515651.patch.ecde868ccbef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651#discussion_r3175609443
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
> @@ -20,7 +20,7 @@ let
>    };
>  in
>  
> -buildGoModule rec {
> +buildGo126Module rec {

bumping go version since release-25.11 defaults to 1.25
