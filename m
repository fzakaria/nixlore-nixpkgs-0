From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Mon, 22 Sep 2025 12:17:53 +0000
Message-ID: <444745.rc2368046190@nixpkgs.nixlore.dev>
In-Reply-To: <444745.rc2367972331@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev> <444745.rc2367972331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#discussion_r2368046190
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
> @@ -64,13 +65,13 @@ let
>  in
>  buildPythonPackage rec {
>    pname = "python3-sipsimple";
> -  version = "5.3.3.2";
> +  version = "5.3.3.2-mac";

This switches away from `nix-update-script`, so disregarded.

Edit: Reevaluating when more time.
