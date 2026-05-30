From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libr3: migrate to pcre2 and modernize
Date: Sat, 30 May 2026 22:41:16 +0000
Message-ID: <526145.rc3329417484@nixpkgs.nixlore.dev>
In-Reply-To: <526145.rc3329390768@nixpkgs.nixlore.dev>
References: <526145@nixpkgs.nixlore.dev> <526145.rc3329390768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526145#discussion_r3329417484
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libr3/package.nix b/pkgs/by-name/li/libr3/package.nix
> @@ -25,14 +29,17 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [ check ];
> -  propagatedBuildInputs = [ pcre ];
> +  propagatedBuildInputs = [ pcre2 ];

https://github.com/nixos/nixpkgs/commit/1f7b8c71a9fbdfaf087e8a55b0179a0b2803e142

That's why commit message bodys are so highly relevant.
