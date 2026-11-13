From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] gnome: 51.0 -> 51.1
Date: Fri, 13 Nov 2026 11:43:05 +0000
Message-ID: <584116.rc4562846200@nixpkgs.nixlore.dev>
In-Reply-To: <584116.patch.7b0ff7c7dd5a@nixpkgs.nixlore.dev>
References: <584116@nixpkgs.nixlore.dev> <584116.patch.7b0ff7c7dd5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584116#discussion_r4562846200
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
> @@ -32,13 +32,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gnome-maps";
> -  version = "51.0";
> +  version = "51.2";

Is it intentional that this is 51.**2** rather than 51.1?
