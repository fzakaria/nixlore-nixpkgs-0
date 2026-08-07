From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Fri, 07 Aug 2026 09:23:29 +0000
Message-ID: <540767.rc3734764409@nixpkgs.nixlore.dev>
In-Reply-To: <540767.patch.7ba3541ff016@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev> <540767.patch.7ba3541ff016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#discussion_r3734764409
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -41,12 +41,17 @@ let
>      args:
>      let
>        hydraPlatforms' = hydraPlatforms;
> +      licenseMap = {
> +        # Deprecated spdxID same as BSD-2-Clause-Views (https://spdx.org/licenses/BSD-2-Clause-FreeBSD.html)
> +        BSD-2-Clause-FreeBSD = lib.licenses.bsd2WithViews;

Corrected this, mixed it up with netbsd before.
