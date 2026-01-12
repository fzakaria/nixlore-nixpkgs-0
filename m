From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.m2crypto : 0.45.1 -> 0.46.2 (python 3.14 support)
Date: Mon, 12 Jan 2026 17:42:46 +0000
Message-ID: <478186.rc2683264941@nixpkgs.nixlore.dev>
In-Reply-To: <478186.rc2681431444@nixpkgs.nixlore.dev>
References: <478186@nixpkgs.nixlore.dev> <478186.rc2681431444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478186#discussion_r2683264941
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
> @@ -58,7 +58,7 @@ buildPythonPackage (finalAttrs: {
>    meta = {
>      description = "Python crypto and SSL toolkit";
>      homepage = "https://gitlab.com/m2crypto/m2crypto";
> -    changelog = "https://gitlab.com/m2crypto/m2crypto/-/blob/${finalAttrs.version}/CHANGES";
> +    changelog = "https://gitlab.com/m2crypto/m2crypto/-/tags/${finalAttrs.version}";

Ok! At first I thought it was a mistake. That's fine by me, no need to change.
