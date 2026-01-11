From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.gto: modernize
Date: Sun, 11 Jan 2026 21:30:28 +0000
Message-ID: <479121.rc2680319787@nixpkgs.nixlore.dev>
In-Reply-To: <479121.patch.635bc5dcf898@nixpkgs.nixlore.dev>
References: <479121@nixpkgs.nixlore.dev> <479121.patch.635bc5dcf898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479121#discussion_r2680319787
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
> @@ -60,11 +61,10 @@ buildPythonPackage rec {
> [...]
> +    writableTmpDirAsHomeHook
>    ];
>  
>    preCheck = ''
> -    export HOME=$(mktemp -d)
> -
>      git config --global user.email "nobody@example.com"
>      git config --global user.name "Nobody"

we also have https://github.com/NixOS/nixpkgs/tree/nixos-25.11/pkgs/by-name/gi/gitSetupHook now
