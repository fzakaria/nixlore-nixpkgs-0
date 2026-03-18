From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 15:13:45 +0000
Message-ID: <500971.rc2954187675@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2954187675
X-GitHub-Login: SomeoneSerge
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

Please do this instead https://github.com/NixOS/nixpkgs/pull/500772/changes#diff-d2f2d4eec88531579ea8fd6a006778441f6f2ffd601ed0e7e7d23faccab47820R46-R52
