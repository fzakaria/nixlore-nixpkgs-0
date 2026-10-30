From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comigo: 1.3.4 -> 1.3.10
Date: Fri, 30 Oct 2026 00:50:46 +0000
Message-ID: <579861.rc4419414099@nixpkgs.nixlore.dev>
In-Reply-To: <579861.rc4417369171@nixpkgs.nixlore.dev>
References: <579861@nixpkgs.nixlore.dev> <579861.rc4417369171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579861#discussion_r4419414099
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comigo/package.nix b/pkgs/by-name/co/comigo/package.nix
> @@ -1,21 +1,21 @@
> [...]
>    lib,
> -  buildGoModule,
> +  buildGoLatestModule,
>    fetchFromGitHub,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGoLatestModule (finalAttrs: {

Developer really like to use the latest version Go, it has already blocked auto-update twice.
OK, changed, didn't cause any rebuild.
