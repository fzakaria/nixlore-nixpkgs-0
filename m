From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidamari: init at 3.6
Date: Tue, 21 Apr 2026 00:56:06 +0000
Message-ID: <440747.rc3114438835@nixpkgs.nixlore.dev>
In-Reply-To: <440747.patch.73b3fd345bd9@nixpkgs.nixlore.dev>
References: <440747@nixpkgs.nixlore.dev> <440747.patch.73b3fd345bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440747#discussion_r3114438835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidamari/package.nix b/pkgs/by-name/hi/hidamari/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    vdpauinfo
> +    webkitgtk_4_1
> +  ];
> +
> +  dependencies = [
> +    ffmpeg
> +    xdg-user-dirs
> +    mesa-demos

dependencies is meant for python packages only.
