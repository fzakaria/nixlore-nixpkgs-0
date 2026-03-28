From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmux: init at 0.60.0
Date: Sat, 28 Mar 2026 08:47:04 +0000
Message-ID: <493537.rc3004519228@nixpkgs.nixlore.dev>
In-Reply-To: <493537.patch.32340a852240@nixpkgs.nixlore.dev>
References: <493537@nixpkgs.nixlore.dev> <493537.patch.32340a852240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493537#discussion_r3004519228
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmux/package.nix b/pkgs/by-name/cm/cmux/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  undmg,
> +  fetchurl,
> +  lib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cmux";
> +  version = "0.60.0";

Latest stable release is v0.62.2 (released 2026-03-14). Might be worth bumping before merge.
