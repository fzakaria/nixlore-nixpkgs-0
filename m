From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl-gsync-demo: move to by-name, modernize
Date: Tue, 04 Nov 2025 08:55:24 +0000
Message-ID: <450992.rc2489330852@nixpkgs.nixlore.dev>
In-Reply-To: <450992.rc2487480644@nixpkgs.nixlore.dev>
References: <450992@nixpkgs.nixlore.dev> <450992.rc2487480644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450992#discussion_r2489330852
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gl-gsync-demo/package.nix b/pkgs/by-name/gl/gl-gsync-demo/package.nix
> @@ -4,11 +4,15 @@
> [...]
> -  libXNVCtrl,
>    libXext,
> +  linuxPackages,
>    lib,
>  }:
>  
> +let
> +  libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;

Thank you, changes applied!
