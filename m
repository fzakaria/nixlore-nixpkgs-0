From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: 1.10.11 -> 1.11.3
Date: Sat, 25 Oct 2025 12:08:28 +0000
Message-ID: <452754.rc2462742517@nixpkgs.nixlore.dev>
In-Reply-To: <452754.patch.dd558a6f146c@nixpkgs.nixlore.dev>
References: <452754@nixpkgs.nixlore.dev> <452754.patch.dd558a6f146c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452754#discussion_r2462742517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
> @@ -1,46 +1,52 @@
> [...]
> +    python3Packages.pyside6
> +    python3Packages.vdf
>    ];
>  
>    build-system = with python3Packages; [
>      setuptools
> +    setuptools-scm
> +    wheel

We don't need wheel here even if it is written in the project file
