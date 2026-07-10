From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Fri, 10 Jul 2026 06:34:41 +0000
Message-ID: <526624.rc3556853191@nixpkgs.nixlore.dev>
In-Reply-To: <526624.rc3556726759@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.rc3556726759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3556853191
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/oo7-server/package.nix b/pkgs/by-name/oo/oo7-server/package.nix
> @@ -29,6 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
>      systemdLibs
>    ];
>  
> +  postFixup = lib.optionalString useWrappedDaemon ''

If its fully functional without the wrapper then I think its fine to leave the option, My assumption was it would run into issues without the correct capabilities.
