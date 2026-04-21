From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidamari: init at 3.6
Date: Tue, 21 Apr 2026 10:48:18 +0000
Message-ID: <440747.rc3116871125@nixpkgs.nixlore.dev>
In-Reply-To: <440747.rc3114438835@nixpkgs.nixlore.dev>
References: <440747@nixpkgs.nixlore.dev> <440747.rc3114438835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440747#discussion_r3116871125
X-GitHub-Login: PerchunPak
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

@SuperSandro2000 moved those to `buildInputs`
