From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: refactor icon theme derivations
Date: Wed, 27 Aug 2025 03:24:25 +0000
Message-ID: <433107.rc2302742586@nixpkgs.nixlore.dev>
In-Reply-To: <433107.r3158147534@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev> <433107.r3158147534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107#discussion_r2302742586
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marwaita-icons/package.nix b/pkgs/by-name/ma/marwaita-icons/package.nix
> @@ -53,6 +54,6 @@ stdenvNoCC.mkDerivation rec {
>      homepage = "https://github.com/darkomarko42/Marwaita-Icons";
>      license = lib.licenses.gpl3Only;
>      platforms = lib.platforms.linux;
> -    maintainers = [ lib.maintainers.romildo ];
> +    maintainers = with lib.maintainers; [ romildo ];

old way preferred for singular usage
