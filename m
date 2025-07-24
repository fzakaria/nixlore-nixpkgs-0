From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 15:08:27 +0000
Message-ID: <428076.rc2228805492@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2228805492
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -448,6 +448,7 @@ mapAliases ({
>    nghttp2 = throw "in 1.52.0 removed deprecated python bindings."; # added 2023-06-08
>    niko-home-control = throw "niko-home-control was removed because Home Assistant switched to nhc"; # added 2025-01-09
>    ninja-python = ninja; # add 2022-08-03
> +  nixpkgs = throw "nixpkgs has been removed as its dependency pythonix as removed"; # added 2025-07-24

What if it was all just a dream?
