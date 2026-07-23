From: "dhogenson" <dhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: init at 0.1.10
Date: Thu, 23 Jul 2026 02:23:00 +0000
Message-ID: <514273.rc3635150539@nixpkgs.nixlore.dev>
In-Reply-To: <514273.rc3623624492@nixpkgs.nixlore.dev>
References: <514273@nixpkgs.nixlore.dev> <514273.rc3623624492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514273#discussion_r3635150539
X-GitHub-Login: dhogenson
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

Ok, that makes sense, so I just make a `update.sh` script and then the update bot runs it and replaces the old `librusty_v8.nix` file.
