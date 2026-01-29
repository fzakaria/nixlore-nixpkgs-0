From: "AdrienCos" <AdrienCos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luciole: init at 2026-01-19
Date: Thu, 29 Jan 2026 23:43:03 +0000
Message-ID: <479390.rc2743988023@nixpkgs.nixlore.dev>
In-Reply-To: <479390.rc2704430974@nixpkgs.nixlore.dev>
References: <479390@nixpkgs.nixlore.dev> <479390.rc2704430974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479390#discussion_r2743988023
X-GitHub-Login: AdrienCos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "luciole";
> +  version = "1.0";

Done! If that's ok with you, I will ping you back once I have some concrete news from upstream :) thanks for the review and the help!
