From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: use copyDesktopItems for desktop entry installation
Date: Fri, 13 Nov 2026 22:52:00 +0000
Message-ID: <565437.rc4569574262@nixpkgs.nixlore.dev>
In-Reply-To: <565437.patch.5a58bacc3e6c@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev> <565437.patch.5a58bacc3e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437#discussion_r4569574262
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsnes/package.nix b/pkgs/by-name/zs/zsnes/package.nix
> @@ -5,15 +5,6 @@
> [...]
> -    icon = "zsnes";
> -    comment = "A SNES emulator";
> -    desktopName = "zsnes";
> -    genericName = "zsnes";
> -    categories = [ "Game" ];
> -  };
>  
>  in

This let-in block is now empty
