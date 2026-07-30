From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.mapclassify: 2.10.0 -> 2.10.0-unstable-2026-07-20
Date: Thu, 30 Jul 2026 08:01:47 +0000
Message-ID: <547316.rc3681020338@nixpkgs.nixlore.dev>
In-Reply-To: <547316.patch.ce5d465e4357@nixpkgs.nixlore.dev>
References: <547316@nixpkgs.nixlore.dev> <547316.patch.ce5d465e4357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547316#discussion_r3681020338
X-GitHub-Login: imincik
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

@onny , I overlooked this change in the original PR. Why is `changelog` disabled ?
