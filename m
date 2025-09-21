From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sun, 21 Sep 2025 12:29:46 +0000
Message-ID: <440950.rc2366209195@nixpkgs.nixlore.dev>
In-Reply-To: <440950.patch.026d54041bab@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.patch.026d54041bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2366209195
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -47,6 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    dontUseJustBuild = true;
> +  dontUseJustCheck = true;

Would be good if the commit message explained _why_.
