From: "danhab99" <danhab99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ev-cmd: init at 1.0.1
Date: Sat, 14 Feb 2026 22:48:09 +0000
Message-ID: <486822.rc2808063235@nixpkgs.nixlore.dev>
In-Reply-To: <486822.rc2807873849@nixpkgs.nixlore.dev>
References: <486822@nixpkgs.nixlore.dev> <486822.rc2807873849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486822#discussion_r2808063235
X-GitHub-Login: danhab99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/ev-cmd/package.nix b/pkgs/by-name/ev/ev-cmd/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

changed to use finalattrs
