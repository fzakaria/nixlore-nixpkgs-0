From: "AdrienCos" <AdrienCos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luciole: init at 2026-01-19
Date: Mon, 19 Jan 2026 13:24:09 +0000
Message-ID: <479390.rc2704764537@nixpkgs.nixlore.dev>
In-Reply-To: <479390.rc2704430974@nixpkgs.nixlore.dev>
References: <479390@nixpkgs.nixlore.dev> <479390.rc2704430974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479390#discussion_r2704764537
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

I've sent an email to the contact address of the authors and updated the version number to use today's date. Should I wait for an answer before we merge this package? Or is it OK to merge as-is, and update the version if/when the authors add one?
