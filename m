From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {libtsm, kmscon}: version bumps
Date: Fri, 02 Jan 2026 17:48:30 +0000
Message-ID: <467831.rc2658140446@nixpkgs.nixlore.dev>
In-Reply-To: <467831.rc2651141998@nixpkgs.nixlore.dev>
References: <467831@nixpkgs.nixlore.dev> <467831.rc2651141998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467831#discussion_r2658140446
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -19,17 +19,21 @@
> [...]
> -    sha256 = "sha256-l7Prt7CsYi4VCnp9xktvqqNT+4djSdO2GvP1JdxhNSI=";
> +    rev = "04dca3ce1453c186a9020d64fadf8d984d2143bc";
> +    sha256 = "sha256-bwmXXSBV+j4mpnAAmZ9SwFqWNY4LKwLYvh2zVJMO0fU=";
>    };
>  
> +  patches = [
> +    ./sandbox.patch # Generate system units where they should be (nix store) instead of /etc/systemd/system
> +  ];

i do not understand this postPatch thing
