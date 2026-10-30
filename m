From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.10.0 -> 2.12.0
Date: Fri, 30 Oct 2026 00:45:08 +0000
Message-ID: <580569.rc4419382815@nixpkgs.nixlore.dev>
In-Reply-To: <580569.patch.3815901c1aa4@nixpkgs.nixlore.dev>
References: <580569@nixpkgs.nixlore.dev> <580569.patch.3815901c1aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580569#discussion_r4419382815
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -1,11 +1,17 @@
>  {
>    lib,
> -  buildNpmPackage,
> +  stdenv,
> +  fetchPnpmDeps,
> +  pnpm_12,
> +  pnpmConfigHook,
> +  cloudflared,

The live share feature requires adjustments in the module which currently blocks all ports but one - for the application itself.
