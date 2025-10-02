From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deco: fix build
Date: Thu, 02 Oct 2025 00:54:34 +0000
Message-ID: <426954.rc2396370434@nixpkgs.nixlore.dev>
In-Reply-To: <426954.rc2393767225@nixpkgs.nixlore.dev>
References: <426954@nixpkgs.nixlore.dev> <426954.rc2393767225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426954#discussion_r2396370434
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deco/package.nix b/pkgs/by-name/de/deco/package.nix
> @@ -5,17 +5,18 @@
> [...]
>    xorg,
> +  xdg-user-dirs,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "deco";
> -  version = "unstable-2019-04-03";
> +  version = "unstable-2025-07-07";

Thank you.
