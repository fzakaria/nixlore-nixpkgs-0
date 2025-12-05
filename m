From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protols: fix well-known types/imports support
Date: Fri, 05 Dec 2025 12:33:42 +0000
Message-ID: <465302.rc2592543600@nixpkgs.nixlore.dev>
In-Reply-To: <465302.patch.efd21ac08bdb@nixpkgs.nixlore.dev>
References: <465302@nixpkgs.nixlore.dev> <465302.patch.efd21ac08bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465302#discussion_r2592543600
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protols/package.nix b/pkgs/by-name/pr/protols/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  pkgs,

Wait, what are you doing
