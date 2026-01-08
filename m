From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bencoding: init at 0.2.6, python3Packages.kapowarr: init at 1.2.0-unstable-2026-01-04, nixos/kapowarr: init service
Date: Thu, 08 Jan 2026 15:29:01 +0000
Message-ID: <476994.rc2672811693@nixpkgs.nixlore.dev>
In-Reply-To: <476994.rc2669640827@nixpkgs.nixlore.dev>
References: <476994@nixpkgs.nixlore.dev> <476994.rc2669640827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476994#discussion_r2672811693
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bencoding/default.nix b/pkgs/development/python-modules/bencoding/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  nix-update-script,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "bencoding";
> +  version = "0.2.6";
> +  format = "wheel";

muscle memory? lol. updated to pull from github instead.
