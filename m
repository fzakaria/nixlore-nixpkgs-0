From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libxc: init at 7.0.0
Date: Fri, 19 Dec 2025 14:09:12 +0000
Message-ID: <471599.rc2635217417@nixpkgs.nixlore.dev>
In-Reply-To: <471599.rc2635176324@nixpkgs.nixlore.dev>
References: <471599@nixpkgs.nixlore.dev> <471599.rc2635176324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471599#discussion_r2635217417
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libxc/python.nix b/pkgs/by-name/li/libxc/python.nix
> @@ -0,0 +1,37 @@
> [...]
> +    cmake
> +  ];
> +
> +  dependencies = [
> +    numpy
> +  ];
> +
> +  dontUseCmakeConfigure = true;

This is required, yes. Otherwise the the cmake hook triggers and the pyproject build fails
