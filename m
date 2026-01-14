From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpd-mpris: 0.4.1 -> 0.4.3
Date: Wed, 14 Jan 2026 18:34:58 +0000
Message-ID: <480061.rc2691593278@nixpkgs.nixlore.dev>
In-Reply-To: <480061.patch.6c658e8c35da@nixpkgs.nixlore.dev>
References: <480061@nixpkgs.nixlore.dev> <480061.patch.6c658e8c35da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480061#discussion_r2691593278
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpd-mpris/package.nix b/pkgs/by-name/mp/mpd-mpris/package.nix
> @@ -2,37 +2,31 @@
>    lib,
>    buildGoModule,
>    fetchFromGitHub,
> -  fetchpatch,
>  }:
>  
> -buildGoModule rec {
> +buildGoModule (finalAttrs: {

Could you separate the PR adding `finalAttrs` support to a separate commit, before the version bump commit?
