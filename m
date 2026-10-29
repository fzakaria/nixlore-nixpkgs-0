From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comigo: 1.3.4 -> 1.3.10
Date: Thu, 29 Oct 2026 20:11:06 +0000
Message-ID: <579861.rc4417369171@nixpkgs.nixlore.dev>
In-Reply-To: <579861.patch.67ac8f7c7c44@nixpkgs.nixlore.dev>
References: <579861@nixpkgs.nixlore.dev> <579861.patch.67ac8f7c7c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579861#discussion_r4417369171
X-GitHub-Login: pbsds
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

our guidelines prefer you don't use `buildGoLatestModule`,  use `buildGo127Module` instead
