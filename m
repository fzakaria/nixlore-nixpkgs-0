From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odamex: 0.9.5 -> 11.0.0
Date: Wed, 20 Aug 2025 15:12:34 +0000
Message-ID: <432760.rc2288499382@nixpkgs.nixlore.dev>
In-Reply-To: <432760.patch.40b7c6f8c81c@nixpkgs.nixlore.dev>
References: <432760@nixpkgs.nixlore.dev> <432760.patch.40b7c6f8c81c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432760#discussion_r2288499382
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
> @@ -1,54 +1,82 @@
> [...]
> +    alsa-lib
>    ];
>  
>    installPhase = ''
>      runHook preInstall
> -  ''
> -  + (
> -    if stdenv.hostPlatform.isDarwin then

You have dropped the macOS wrapper with no replacement?
