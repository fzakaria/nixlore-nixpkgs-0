From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: 0.29.3 -> 0.29.7
Date: Sat, 26 Jul 2025 19:36:28 +0000
Message-ID: <426026.rc2233218661@nixpkgs.nixlore.dev>
In-Reply-To: <426026.rc2213401122@nixpkgs.nixlore.dev>
References: <426026@nixpkgs.nixlore.dev> <426026.rc2213401122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426026#discussion_r2233218661
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
> @@ -1,23 +1,23 @@
>  {
>    lib,
>    stdenv,
> -  buildGoModule,
> +  buildGo125Module,

go 1.24.5 reached `master` (and `nixos-unstable-small`) as of ~two hours ago.
can you remove your patch and also update to the newer apko versions that were released over the past few days?

thanks :)
