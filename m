From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yt-dlp: exclude secretstorage dependency on Darwin
Date: Thu, 26 Feb 2026 14:47:17 +0000
Message-ID: <493943.rc2859453948@nixpkgs.nixlore.dev>
In-Reply-To: <493943.rc2852002602@nixpkgs.nixlore.dev>
References: <493943@nixpkgs.nixlore.dev> <493943.rc2852002602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493943#discussion_r2859453948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

We are not consuming it in the build, so that does not change anything
