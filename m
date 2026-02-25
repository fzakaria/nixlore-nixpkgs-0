From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yt-dlp: exclude secretstorage dependency on Darwin
Date: Wed, 25 Feb 2026 10:14:28 +0000
Message-ID: <493943.rc2852096948@nixpkgs.nixlore.dev>
In-Reply-To: <493943.rc2852002602@nixpkgs.nixlore.dev>
References: <493943@nixpkgs.nixlore.dev> <493943.rc2852002602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493943#discussion_r2852096948
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

Sure!
