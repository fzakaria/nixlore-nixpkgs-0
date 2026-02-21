From: "ismay-tue" <ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kara: 0.8.0 -> 0.8.0-unstable-2026-02-20
Date: Sat, 21 Feb 2026 15:54:28 +0000
Message-ID: <492805.rc2836307146@nixpkgs.nixlore.dev>
In-Reply-To: <492805.rc2836286489@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev> <492805.rc2836286489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805#discussion_r2836307146
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
> @@ -7,22 +7,41 @@
> [...]
> -    hash = "sha256-gdYwgHNnkvayd7GK9H8AZHeKL589hU6MN9DXiUkSU3A=";
> +    rev = "2c9f7926d2da41324e9f56355be314a5c76fe022";
> +    hash = "sha256-SqFEtz4X9ZbzA4hEgHLDIqhQE0kuB6ht5i1gyFeEHyM=";
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> +  nativeBuildInputs = with pkgs; [

Thanks for walking me through this. I just ported the flake I had, without having too much of an idea of what I'm doing, so I appreciate the feedback.

Moved the build inputs. Hoping that this is at least more correct. Not sure if I need the qt6 prefix for wrapQtAppsHook though.
