From: "haterdotdev" <haterdotdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvdpau-va-gl: update to latest git
Date: Mon, 06 Oct 2025 21:02:08 +0000
Message-ID: <449230.rc2408557398@nixpkgs.nixlore.dev>
In-Reply-To: <449230.rc2408241690@nixpkgs.nixlore.dev>
References: <449230@nixpkgs.nixlore.dev> <449230.rc2408241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449230#discussion_r2408557398
X-GitHub-Login: haterdotdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
> @@ -15,15 +15,15 @@
>    libGLU,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "libvdpau-va-gl";
> -  version = "0.4.2";
> +  version = "git-a845e87";

> Please review our versioning guidelines. https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
> 
> This should be `0.4.2-unstable-[whatever]`

I'll fix that ASAP, thanks for your review, i'll take a better look into the conventions.
