From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5.qtwebkit: drop
Date: Sun, 26 Apr 2026 20:03:17 +0000
Message-ID: <513769.rc3144081155@nixpkgs.nixlore.dev>
In-Reply-To: <513769.patch.ad2d8e9cfe4c@nixpkgs.nixlore.dev>
References: <513769@nixpkgs.nixlore.dev> <513769.patch.ad2d8e9cfe4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513769#discussion_r3144081155
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11693,10 +11693,6 @@ with pkgs;
>      }
>    );
>  
> -  ### SCIENCE/ROBOTICS
> -
> -  apmplanner2 = libsForQt5.callPackage ../applications/science/robotics/apmplanner2 { };
> -

I’m proud to be a part of the effort that finally eliminates science.
