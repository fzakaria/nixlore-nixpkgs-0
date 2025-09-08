From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-dl-ng: init at 0.33.0
Date: Mon, 08 Sep 2025 04:31:42 +0000
Message-ID: <441046.rc2329110238@nixpkgs.nixlore.dev>
In-Reply-To: <441046.patch.960f5cf7ee8b@nixpkgs.nixlore.dev>
References: <441046@nixpkgs.nixlore.dev> <441046.patch.960f5cf7ee8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441046#discussion_r2329110238
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-dl-ng/package.nix b/pkgs/by-name/ti/tidal-dl-ng/package.nix
> @@ -0,0 +1,58 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +python3Packages.buildPythonPackage rec {

either use `buildPythonApplication` (if it's not supposed to be a library) or move it to `python-modules` (if it is)
