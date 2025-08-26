From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Tue, 26 Aug 2025 22:45:39 +0000
Message-ID: <437306.rc2302308841@nixpkgs.nixlore.dev>
In-Reply-To: <437306.patch.2476aa8893a2@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev> <437306.patch.2476aa8893a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#discussion_r2302308841
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
> @@ -3,7 +3,7 @@
>    stdenv,
>    buildPythonPackage,
>    fetchFromGitHub,
> -  lsprotocol,
> +  lsprotocol2023,

While we are here, could we add a version regex pinning pygls to 1.x versions? Otherwise the bot will keep trying to update to alphas.
