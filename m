From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Thu, 14 May 2026 13:11:06 +0000
Message-ID: <513691.rc3241549006@nixpkgs.nixlore.dev>
In-Reply-To: <513691.rc3236895524@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.rc3236895524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3241549006
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5534,9 +5534,6 @@ with pkgs;
>      ];
>    };
>  
> -  # Does not actually depend on Qt 5
> -  inherit (plasma5Packages) extra-cmake-modules;

See #520098
