From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artix-games-launcher: init at 2.20
Date: Wed, 27 Aug 2025 06:18:33 +0000
Message-ID: <437315.rc2302968586@nixpkgs.nixlore.dev>
In-Reply-To: <437315.patch.0eabec273360@nixpkgs.nixlore.dev>
References: <437315@nixpkgs.nixlore.dev> <437315.patch.0eabec273360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437315#discussion_r2302968586
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artix-games-launcher/package.nix b/pkgs/by-name/ar/artix-games-launcher/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    homepage = "https://www.artix.com/downloads/artixlauncher";
> +    license = lib.licenses.unfree;
> +    mainProgram = "artix-game-launcher";
> +    maintainers = with lib.maintainers; [ jtliang24 ];
> +    platforms = with lib.platforms; [ "x86_64-linux" ];
> +  };
> +
> +  extraPkgs = pkgs: [ ];

if empty, why setting it?
