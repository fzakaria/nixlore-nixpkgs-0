From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.15.0 -> 0.15.1
Date: Sat, 21 Mar 2026 14:06:26 +0000
Message-ID: <501955.rc2969627154@nixpkgs.nixlore.dev>
In-Reply-To: <501955.patch.2a894ad59322@nixpkgs.nixlore.dev>
References: <501955@nixpkgs.nixlore.dev> <501955.patch.2a894ad59322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501955#discussion_r2969627154
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustls-ffi/package.nix b/pkgs/by-name/ru/rustls-ffi/package.nix
> @@ -76,6 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
>        asl20
>        isc
>      ];
> -    maintainers = [ lib.maintainers.lesuisse ];
> +    maintainers = [ lib.maintainers.lesuisse lib.maintainers.cpu ];

cc @LeSuisse Are you open to another maintainer here? :-)
