From: "BlackHoleFox" <BlackHoleFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: 1.11.2 -> 1.12.0
Date: Sun, 01 Nov 2026 18:30:02 +0000
Message-ID: <581734.rc4436834217@nixpkgs.nixlore.dev>
In-Reply-To: <581734.rc4435708718@nixpkgs.nixlore.dev>
References: <581734@nixpkgs.nixlore.dev> <581734.rc4435708718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581734#discussion_r4436834217
X-GitHub-Login: BlackHoleFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebula/package.nix b/pkgs/by-name/ne/nebula/package.nix
> @@ -1,23 +1,23 @@
> [...]
> +  buildGoLatestModule,
>    fetchFromGitHub,
>    nixosTests,
>    withPkcs11 ? true,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGoLatestModule (finalAttrs: {

Yeah I was on the fence which was better, but pushed up the requested update :)
