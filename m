From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: rename references to old xorg package names to their new names
Date: Fri, 06 Feb 2026 10:00:59 +0000
Message-ID: <487427.rc2773286600@nixpkgs.nixlore.dev>
In-Reply-To: <487427.patch.222ddfe487f7@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev> <487427.patch.222ddfe487f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427#discussion_r2773286600
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1017,8 +1017,36 @@ mapAliases {
> [...]
> +  libXt = libxt;
>    libXtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
> +  libXtst = libxtst;
> +  libXv = libxv;
> +  libXvMC = libxvmc;
> +  libXxf86dga = libxxf86dga;
> +  libXxf86misc = libxxf86misc;
> +  libXxf86vm = libxxf86vm;

Forgot to add the `# Added 2026-02-06` comments here
