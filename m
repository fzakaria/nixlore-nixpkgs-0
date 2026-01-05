From: "bivsk" <bivsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: do not build against nodejs 24
Date: Mon, 05 Jan 2026 02:17:27 +0000
Message-ID: <476561.rc2660124042@nixpkgs.nixlore.dev>
In-Reply-To: <476561.rc2660116066@nixpkgs.nixlore.dev>
References: <476561@nixpkgs.nixlore.dev> <476561.rc2660116066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476561#discussion_r2660124042
X-GitHub-Login: bivsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inshellisense/package.nix b/pkgs/by-name/in/inshellisense/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  pkgs,
>    stdenv,
>    buildNpmPackage,
>    fetchFromGitHub,

thanks! wasn't even aware you could do this!
