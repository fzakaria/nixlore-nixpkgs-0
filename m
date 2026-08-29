From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sat, 29 Aug 2026 22:18:20 +0000
Message-ID: <557740.rc3887825025@nixpkgs.nixlore.dev>
In-Reply-To: <557740.patch.afac496a22be@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.patch.afac496a22be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3887825025
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eartag/package.nix b/pkgs/by-name/ea/eartag/package.nix
> @@ -78,20 +78,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> -  passthru = {
> -    updateScript = nix-update-script { };
> -  };
> +  passthru.updateScript = nix-update-script { };

Here too.
