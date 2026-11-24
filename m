From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putioarr: init at v0.6.17
Date: Tue, 24 Nov 2026 12:29:49 +0000
Message-ID: <592527.rc4679990204@nixpkgs.nixlore.dev>
In-Reply-To: <592527.rc4679926764@nixpkgs.nixlore.dev>
References: <592527@nixpkgs.nixlore.dev> <592527.rc4679926764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592527#discussion_r4679990204
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/putioarr/package.nix b/pkgs/by-name/pu/putioarr/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

ah good point! done
