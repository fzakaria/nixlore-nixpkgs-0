From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.mapclassify: 2.10.0 -> 2.10.0-unstable-2026-07-20
Date: Thu, 30 Jul 2026 10:04:49 +0000
Message-ID: <547316.rc3681804927@nixpkgs.nixlore.dev>
In-Reply-To: <547316.rc3681020338@nixpkgs.nixlore.dev>
References: <547316@nixpkgs.nixlore.dev> <547316.rc3681020338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547316#discussion_r3681804927
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapclassify/default.nix b/pkgs/development/python-modules/mapclassify/default.nix
> @@ -91,7 +95,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Classification Schemes for Choropleth Maps";
>      homepage = "https://pysal.org/mapclassify/";
> -    changelog = "https://github.com/pysal/mapclassify/releases/tag/${src.tag}";
> +    #changelog = "https://github.com/pysal/mapclassify/releases/tag/${src.tag}";

because tag is currently disabled
