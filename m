From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {libappindicator,libdbusmenu,libindicator}-gtk2: drop
Date: Tue, 11 Aug 2026 02:52:16 +0000
Message-ID: <551259.rc3754918614@nixpkgs.nixlore.dev>
In-Reply-To: <551259.rc3754847088@nixpkgs.nixlore.dev>
References: <551259@nixpkgs.nixlore.dev> <551259.rc3754847088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551259#discussion_r3754918614
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5924,8 +5929,7 @@ with pkgs;
>  
>    lcms = lcms2;
>  
> -  libappindicator-gtk2 = libappindicator.override { gtkVersion = "2"; };
> -  libappindicator-gtk3 = libappindicator.override { gtkVersion = "3"; };
> +  libappindicator-gtk3 = libappindicator;

something like these last two commits?
