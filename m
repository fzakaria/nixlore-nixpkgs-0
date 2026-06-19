From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papra: 26.4.0 -> 26.5.0
Date: Fri, 19 Jun 2026 12:44:18 +0000
Message-ID: <531079.rc3442545619@nixpkgs.nixlore.dev>
In-Reply-To: <531079.patch.288e0e173850@nixpkgs.nixlore.dev>
References: <531079@nixpkgs.nixlore.dev> <531079.patch.288e0e173850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531079#discussion_r3442545619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
> @@ -1,37 +1,41 @@
> [...]
> -    hash = "sha256-wQdDBS+QRarZhEIRmLQ4VRtq73I5YFIN2P3ZtAZWvxw=";
> +    hash = "sha256-BOeApLfB1NR07izBM3ChHqzgGx3xf1NkAXqKVeMzqx4=";
>    };
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm;
>      fetcherVersion = 3;

Can we update this to 4?
