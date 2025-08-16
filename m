From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Sat, 16 Aug 2025 15:42:13 +0000
Message-ID: <432183.rc2280481351@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2280481351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-epic-integration/package.nix b/pkgs/by-name/he/heroic-epic-integration/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  cmakeFlags = [ (lib.cmakeFeature "CMAKE_TOOLCHAIN_FILE" "../windows.cmake") ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    cp heroic-epic-integration.exe $out/EpicGamesLauncher.exe

Same here
