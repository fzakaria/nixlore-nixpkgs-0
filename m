From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshcentral: rewrite with buildNpmPackage
Date: Mon, 09 Mar 2026 14:33:03 +0000
Message-ID: <493026.rc2905821479@nixpkgs.nixlore.dev>
In-Reply-To: <493026.patch.fca2a886e2af@nixpkgs.nixlore.dev>
References: <493026@nixpkgs.nixlore.dev> <493026.patch.fca2a886e2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493026#discussion_r2905821479
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshcentral/package.nix b/pkgs/by-name/me/meshcentral/package.nix
> @@ -1,51 +1,40 @@
> [...]
> +    ./run.patch
> +    # Add `optionalDependencies` that are used during runtime, to
> +    # `package{,-lock}.json`.
> +    ./optionalDependencies.patch
>    ];
>  
> -  packageJSON = ./package.json;
> -  yarnLock = ./yarn.lock;

yarn.lock is unused now and should be removed, no?
