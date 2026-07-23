From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libr3: migrate to pcre2 and modernize
Date: Thu, 23 Jul 2026 12:44:48 +0000
Message-ID: <526145.rc3638159650@nixpkgs.nixlore.dev>
In-Reply-To: <526145.rc3329390768@nixpkgs.nixlore.dev>
References: <526145@nixpkgs.nixlore.dev> <526145.rc3329390768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526145#discussion_r3638159650
X-GitHub-Login: GrimmTheShrimp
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

Actually needed, see https://github.com/NixOS/nixpkgs/pull/526145#discussion_r3638137176
