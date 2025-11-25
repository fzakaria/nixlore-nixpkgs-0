From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undollar: 1.0.0-unstable-2018-09-14 -> 0-unstable-2018-09-14
Date: Tue, 25 Nov 2025 03:06:17 +0000
Message-ID: <464739.rc2558406541@nixpkgs.nixlore.dev>
In-Reply-To: <464739.patch.ebb1495bc3f6@nixpkgs.nixlore.dev>
References: <464739@nixpkgs.nixlore.dev> <464739.patch.ebb1495bc3f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464739#discussion_r2558406541
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undollar/package.nix b/pkgs/by-name/un/undollar/package.nix
> @@ -3,11 +3,12 @@
> [...]
>    nodejs,
> +  nix-update-script,
>  }:
>  
>  stdenvNoCC.mkDerivation {
>    pname = "undollar";
> -  version = "1.0.0-unstable-2018-09-14";
> +  version = "0-unstable-2018-09-14";

https://github.com/xtyrrell/undollar/blob/master/package.json#L3
