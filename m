From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytcast: 1.4.0 -> 1.4.1
Date: Mon, 27 Apr 2026 18:20:36 +0000
Message-ID: <496345.rc3149358360@nixpkgs.nixlore.dev>
In-Reply-To: <496345.rc3086626028@nixpkgs.nixlore.dev>
References: <496345@nixpkgs.nixlore.dev> <496345.rc3086626028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496345#discussion_r3149358360
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytcast/package.nix b/pkgs/by-name/yt/ytcast/package.nix
> @@ -1,18 +1,18 @@
>  {
>    lib,
> -  buildGoModule,
> +  buildGo126Module,
>    fetchFromGitHub,
>  }:
>  
> -buildGoModule (finalAttrs: {

Fixed
