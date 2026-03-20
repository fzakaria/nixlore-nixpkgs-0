From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Fri, 20 Mar 2026 16:47:01 +0000
Message-ID: <500971.rc2966836312@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2954187675@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2954187675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2966836312
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
> @@ -44,6 +44,10 @@ python3Packages.buildPythonApplication {
>      python3Packages.setuptools
>    ];
>  
> +  checkPhase = ''
> +    python3 test.py
> +  '';
> +

Seems like bikeshedding to me at this point. I am still open for good reasons.
