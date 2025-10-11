From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coverage-reporter: init at 0.6.17
Date: Sat, 11 Oct 2025 21:26:35 +0000
Message-ID: <442704.rc2423138620@nixpkgs.nixlore.dev>
In-Reply-To: <442704.rc2423085061@nixpkgs.nixlore.dev>
References: <442704@nixpkgs.nixlore.dev> <442704.rc2423085061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442704#discussion_r2423138620
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coverage-reporter/package.nix b/pkgs/by-name/co/coverage-reporter/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  crystal_1_17,
> +  fetchFromGitHub,
> +  ...
> +}:
> +crystal_1_17.buildCrystalPackage rec {

You're right — after checking other crystal packages, they all use ⁠rec.
