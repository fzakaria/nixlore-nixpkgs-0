From: "Username404-59" <Username404-59@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayle: use system sqlite
Date: Sun, 08 Nov 2026 00:12:24 +0000
Message-ID: <584719.rc4504277239@nixpkgs.nixlore.dev>
In-Reply-To: <584719.rc4504146446@nixpkgs.nixlore.dev>
References: <584719@nixpkgs.nixlore.dev> <584719.rc4504146446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584719#discussion_r4504277239
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
> @@ -119,6 +121,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      })
>    ];
>  
> +  env.LIBSQLITE3_SYS_USE_PKG_CONFIG = true;

ohh understood
