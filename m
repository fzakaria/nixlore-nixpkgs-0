From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: init at 0.1.10
Date: Wed, 22 Jul 2026 18:52:15 +0000
Message-ID: <514273.rc3632953419@nixpkgs.nixlore.dev>
In-Reply-To: <514273.rc3623624492@nixpkgs.nixlore.dev>
References: <514273@nixpkgs.nixlore.dev> <514273.rc3623624492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514273#discussion_r3632953419
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obscura/librusty_v8.nix b/pkgs/by-name/ob/obscura/librusty_v8.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +}:
> +
> +let
> +  version = "137.3.0";

As a first step it would be good to write an `updateScript`. (You also need to expose the package in obscura.passthru, otherwise you can't really run the script)
