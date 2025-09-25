From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draco: move to by-name, minimize
Date: Thu, 25 Sep 2025 08:07:21 +0000
Message-ID: <440070.rc2378158327@nixpkgs.nixlore.dev>
In-Reply-To: <440070.patch.4f5c50df5581@nixpkgs.nixlore.dev>
References: <440070@nixpkgs.nixlore.dev> <440070.patch.4f5c50df5581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440070#discussion_r2378158327
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draco/tinygltf.nix b/pkgs/by-name/dr/draco/tinygltf.nix
> @@ -2,30 +2,27 @@
> [...]
> +  meta = {
>      description = "Header only C++11 tiny glTF 2.0 library";
>      homepage = "https://github.com/syoyo/tinygltf";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ jansol ];
> -    platforms = platforms.all;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jansol ];

Please change the maintainer here as well.
