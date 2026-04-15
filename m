From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igf: init at 1.1.2
Date: Wed, 15 Apr 2026 12:29:42 +0000
Message-ID: <504271.rc3086420482@nixpkgs.nixlore.dev>
In-Reply-To: <504271.patch.e42e70cc1fd1@nixpkgs.nixlore.dev>
References: <504271@nixpkgs.nixlore.dev> <504271.patch.e42e70cc1fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504271#discussion_r3086420482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frida-node-prebuilds/package.nix b/pkgs/by-name/fr/frida-node-prebuilds/package.nix
> @@ -0,0 +1,82 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +}:
> +
> +let
> +  prebuildsBySystem = {

Should we write an update script for this?
