From: "pjrm" <pjrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] securo: init at 0.23.0, nixos/securo: init module, nixos/tests/securo: init tests
Date: Sun, 29 Nov 2026 17:18:48 +0000
Message-ID: <533641.rc4732371382@nixpkgs.nixlore.dev>
In-Reply-To: <533641.rc4572793009@nixpkgs.nixlore.dev>
References: <533641@nixpkgs.nixlore.dev> <533641.rc4572793009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533641#discussion_r4732371382
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/securo/package.nix b/pkgs/by-name/se/securo/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +
> +let
> +  frontend =
> +    finalAttrs:
> +    buildNpmPackage {
> +      pname = "securo-frontend";
> +      inherit (finalAttrs) src version;
> +      npmDepsHash = "sha256-E3vhRzNfu7Wpf9e2g180OroC9pzHS2dBk+Ugb1jftyo=";

Thanks for the tip! I've applied your suggestion and upgraded to the latest version of Securo (v0.23.0).
