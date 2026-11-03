From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 1.14.5 -> 1.15.0
Date: Tue, 03 Nov 2026 16:34:04 +0000
Message-ID: <582302.rc4457590160@nixpkgs.nixlore.dev>
In-Reply-To: <582302.rc4452096395@nixpkgs.nixlore.dev>
References: <582302@nixpkgs.nixlore.dev> <582302.rc4452096395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582302#discussion_r4457590160
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -40,17 +40,17 @@ let
> [...]
> -      hash = "sha256-uh0ucHCs/7OaeV6BxIw6IRnES+UmM33Y/1iWPzqyBSo=";
> +      hash = "sha256-fhvdgvxl3MPAPeW4qFqNeSWPlGQronmHwtEYi5dj6QM=";
>      };
>  
>      aarch64-darwin = fetchurl {
>        url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.dmg";
> -      hash = "sha256-vnnmQQ2A+nBSGKpOjLJM6EGM8W4TvkA2InpWWbH2qrI=";
> +      hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";

your aarch64-darwin hash is the same as x86_64-linux. i don't think that we found a collision in sha-256, so please correctly rewrite the commit
