From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin4: init at 1.2.1-dc05e3ea
Date: Sat, 13 Dec 2025 15:20:16 +0000
Message-ID: <455311.rc2616362889@nixpkgs.nixlore.dev>
In-Reply-To: <455311.patch.13c60223cdd4@nixpkgs.nixlore.dev>
References: <455311@nixpkgs.nixlore.dev> <455311.patch.13c60223cdd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455311#discussion_r2616362889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin4/package.nix b/pkgs/by-name/od/odin4/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchzip,
> +  autoPatchelfHook,
> +}:
> +stdenv.mkDerivation {
> +  pname = "odin4";
> +  version = "1.2.1-dc05e3ea";

I would like to see the forum thread to verify that verison.
