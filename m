From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypillowfight: 0.3.0-unstable-2024-07-07 -> 0.3.1
Date: Tue, 12 Aug 2025 20:28:24 +0000
Message-ID: <433141.rc2271141355@nixpkgs.nixlore.dev>
In-Reply-To: <433141.patch.7b0551b4abde@nixpkgs.nixlore.dev>
References: <433141@nixpkgs.nixlore.dev> <433141.patch.7b0551b4abde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433141#discussion_r2271141355
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypillowfight/default.nix b/pkgs/development/python-modules/pypillowfight/default.nix
> @@ -8,17 +9,16 @@
> [...]
> -    # Currently no tagged release past 0.3.0 and we need these patches to fix Python 3.12 compat
> -    rev = "4d5f739b725530cd61e709071d31e9f707c64bd6";
> -    hash = "sha256-o5FzUSDq0lwkXGXRMsS5NB/Mp4Ie833wkxKPziR23f4=";
> +    tag = version;
> +    hash = "sha256-ZH1Eg8GLe3LZ7elohQCYCToEvx8bGaRSrcsT+qSY9s4=";
>    };
>  
>    prePatch = ''

Can you tweak this to `postPatch`, I believe that is the convention for applying patches. LGTM otherwise
