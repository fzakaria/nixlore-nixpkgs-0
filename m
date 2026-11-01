From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: enable Darwin support
Date: Sun, 01 Nov 2026 18:23:46 +0000
Message-ID: <581845.rc4436815347@nixpkgs.nixlore.dev>
In-Reply-To: <581845.rc4436642471@nixpkgs.nixlore.dev>
References: <581845@nixpkgs.nixlore.dev> <581845.rc4436642471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581845#discussion_r4436815347
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
> @@ -27,6 +27,11 @@ stdenv.mkDerivation {
>      zlib
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''

I've tried and it seems be working w/o such patch
