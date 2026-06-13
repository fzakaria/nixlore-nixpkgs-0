From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.lime: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Sat, 13 Jun 2026 15:44:59 +0000
Message-ID: <530733.rc3408191360@nixpkgs.nixlore.dev>
In-Reply-To: <530733.patch.4888b12c8ee3@nixpkgs.nixlore.dev>
References: <530733@nixpkgs.nixlore.dev> <530733.patch.4888b12c8ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530733#discussion_r3408191360
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lime/default.nix b/pkgs/development/python-modules/lime/default.nix
> @@ -55,8 +63,8 @@ buildPythonPackage rec {
>    meta = {
>      description = "Local Interpretable Model-Agnostic Explanations for machine learning classifiers";
>      homepage = "https://github.com/marcotcr/lime";
> -    changelog = "https://github.com/marcotcr/lime/releases/tag/${version}";
> +    changelog = "https://github.com/marcotcr/lime/releases/tag/${finalAttrs.version}";

This return 404s, but it is because upstream github did not tag the release, nothing is wrong here.
