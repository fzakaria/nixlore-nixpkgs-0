From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: fix cygwin build
Date: Sun, 07 Dec 2025 16:15:26 +0000
Message-ID: <468273.rc2596417302@nixpkgs.nixlore.dev>
In-Reply-To: <468273.rc2595652627@nixpkgs.nixlore.dev>
References: <468273@nixpkgs.nixlore.dev> <468273.rc2595652627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468273#discussion_r2596417302
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
> @@ -105,5 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
>        thoughtpolice
>        tmarkus
>      ];
> +    broken = hwloc.meta.broken;

CC @NixOS/nixpkgs-core interesting case where `broken` out of the box isn't expressive enough to do what we want.
