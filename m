From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Fri, 10 Jul 2026 06:25:38 +0000
Message-ID: <526624.rc3556814197@nixpkgs.nixlore.dev>
In-Reply-To: <526624.rc3556726759@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.rc3556726759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3556814197
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/oo7-server/package.nix b/pkgs/by-name/oo/oo7-server/package.nix
> @@ -29,6 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
>      systemdLibs
>    ];
>  
> +  postFixup = lib.optionalString useWrappedDaemon ''

I did want to leave the possibility to add `oo7-server` to `systemPackages` without having to enable the whole module (I don't know why anyone would want that but wanted to leave the option). If it is really unnecessary I could just remove it
