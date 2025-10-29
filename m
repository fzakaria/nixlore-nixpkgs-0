From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 4.15.0 -> 4.16.0
Date: Wed, 29 Oct 2025 19:58:09 +0000
Message-ID: <455772.rc2475186814@nixpkgs.nixlore.dev>
In-Reply-To: <455772.patch.9258dea3a9c0@nixpkgs.nixlore.dev>
References: <455772@nixpkgs.nixlore.dev> <455772.patch.9258dea3a9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455772#discussion_r2475186814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-cola/package.nix b/pkgs/by-name/gi/git-cola/package.nix
> @@ -14,32 +14,32 @@
> [...]
> -  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ qt5.qtwayland ];
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
>  
>    propagatedBuildInputs = [
>      git
>    ]
>    ++ (with python3Packages; [
>      setuptools

setuptools should go to build-system
