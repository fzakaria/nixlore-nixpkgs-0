From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warzone2100: add Darwin app bundle support
Date: Sun, 31 May 2026 19:32:49 +0000
Message-ID: <523847.rc3330817277@nixpkgs.nixlore.dev>
In-Reply-To: <523847.rc3330407844@nixpkgs.nixlore.dev>
References: <523847@nixpkgs.nixlore.dev> <523847.rc3330407844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523847#discussion_r3330817277
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
> @@ -97,6 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper
>    ];
>  
> +  NIX_CFLAGS_COMPILE = lib.optional stdenv.hostPlatform.isDarwin "-fobjc-arc";

I've never heard about optionalString 😲 I will check out CFLAGS.
