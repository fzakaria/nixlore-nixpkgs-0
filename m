From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scarab: build with .NET 10, modernize
Date: Sun, 29 Nov 2026 01:17:21 +0000
Message-ID: <594666.rc4729540485@nixpkgs.nixlore.dev>
In-Reply-To: <594666.patch.1d81fb841001@nixpkgs.nixlore.dev>
References: <594666@nixpkgs.nixlore.dev> <594666.patch.1d81fb841001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594666#discussion_r4729540485
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
> @@ -77,13 +87,13 @@ buildDotnetModule rec {
>      })
>    ];
>  
> -  passthru.updateScript = ./update.sh;
> +  passthru.updateScript = nix-update-script { };

huh i wonder why i used a custom script if nix-update-script works on dotnet,,, haha
