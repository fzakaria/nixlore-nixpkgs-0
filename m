From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhd: init at 2.6.0-unstable
Date: Wed, 08 Oct 2025 07:34:37 +0000
Message-ID: <449643.rc2412876702@nixpkgs.nixlore.dev>
In-Reply-To: <449643.rc2412498202@nixpkgs.nixlore.dev>
References: <449643@nixpkgs.nixlore.dev> <449643.rc2412498202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449643#discussion_r2412876702
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openhd/package.nix b/pkgs/by-name/op/openhd/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +, poco
> +, withSDL2 ? false
> +, SDL2
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "OpenHD";
> +  version = "2.6-evo";

changed the version, lmk if it's fine now
