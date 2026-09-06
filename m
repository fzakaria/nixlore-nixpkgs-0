From: "onelocked" <onelocked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weather-icons: use installFonts
Date: Sun, 06 Sep 2026 19:57:05 +0000
Message-ID: <560637.rc3945102786@nixpkgs.nixlore.dev>
In-Reply-To: <560637.rc3945066660@nixpkgs.nixlore.dev>
References: <560637@nixpkgs.nixlore.dev> <560637.rc3945066660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560637#discussion_r3945102786
X-GitHub-Login: onelocked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weather-icons/package.nix b/pkgs/by-name/we/weather-icons/package.nix
> @@ -13,13 +14,11 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +    installFonts
> +  ];
>  
> -    install -Dm644 _docs/font-source/weathericons-regular.otf -t $out/share/fonts/opentype
> -
> -    runHook postInstall
> -  '';
> +  preInstall = "cd ./_docs/font-source";

I've applied your suggestion and added you as a co-author. I will keep the sourceRoot in mind for the future. Thanks, I really appreciate your review.
