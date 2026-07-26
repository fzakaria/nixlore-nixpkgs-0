From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parselmouth: fix pname
Date: Sun, 26 Jul 2026 15:40:06 +0000
Message-ID: <545730.rc3652837671@nixpkgs.nixlore.dev>
In-Reply-To: <545730.rc3652358832@nixpkgs.nixlore.dev>
References: <545730@nixpkgs.nixlore.dev> <545730.rc3652358832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545730#discussion_r3652837671
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12823,7 +12823,7 @@ self: super: with self; {
>  
>    parsel = callPackage ../development/python-modules/parsel { };
>  
> -  parselmouth = callPackage ../development/python-modules/parselmouth { };
> +  praat-parselmouth = callPackage ../development/python-modules/praat-parselmouth { };

Fixed, thanks
