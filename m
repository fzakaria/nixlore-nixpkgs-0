From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlopt: 2.10.0 -> 2.10.1
Date: Mon, 16 Feb 2026 14:51:30 +0000
Message-ID: <488899.rc2812804018@nixpkgs.nixlore.dev>
In-Reply-To: <488899.patch.5695f82fec76@nixpkgs.nixlore.dev>
References: <488899@nixpkgs.nixlore.dev> <488899.patch.5695f82fec76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488899#discussion_r2812804018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nl/nlopt/package.nix b/pkgs/by-name/nl/nlopt/package.nix
> @@ -20,7 +20,7 @@
>    # Optionally exclude Luksan solvers to allow licensing under MIT
>    withoutLuksanSolvers ? false,
>    # Build static on-demand
> -  withStatic ? stdenv.hostPlatform.isStatic,
> +  isStatic ? stdenv.hostPlatform.isStatic,

I would suggest to not rename this as anyone using it, also needs to rename it. If the flag is no longer required, we could also inline the check.
