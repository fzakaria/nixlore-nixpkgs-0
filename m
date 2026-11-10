From: "cdombroski" <cdombroski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knossosnet: 1.3.13 -> 1.3.14
Date: Tue, 10 Nov 2026 02:51:48 +0000
Message-ID: <585709.rc4520599893@nixpkgs.nixlore.dev>
In-Reply-To: <585709.patch.29cd8a105d98@nixpkgs.nixlore.dev>
References: <585709@nixpkgs.nixlore.dev> <585709.patch.29cd8a105d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585709#discussion_r4520599893
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
> @@ -56,9 +52,7 @@ buildDotnetModule (finalAttrs: {
>      })
>    ];
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> -  # IO errors in build due to solution building race
> -  enableParallelBuilding = false;

Are we certain this isn't needed? It was recently dropped and readded
