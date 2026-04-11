From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: wrap dashboard with adb for wired functions
Date: Sat, 11 Apr 2026 20:08:11 +0000
Message-ID: <509067.rc3068535329@nixpkgs.nixlore.dev>
In-Reply-To: <509067.rc3068529470@nixpkgs.nixlore.dev>
References: <509067@nixpkgs.nixlore.dev> <509067.rc3068529470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509067#discussion_r3068535329
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -179,7 +181,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    preFixup = lib.optional (!clientLibOnly) ''
>      wrapQtApp "$out/bin/wivrn-dashboard" \
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]} \
> +      --prefix PATH : ${android-tools}/bin

+1
