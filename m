From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sat, 07 Feb 2026 07:51:48 +0000
Message-ID: <464258.rc2777230960@nixpkgs.nixlore.dev>
In-Reply-To: <464258.r3766588343@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.r3766588343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2777230960
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-cups-driver/package.nix b/pkgs/by-name/ro/rollo-cups-driver/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  cups,
> +  fetchzip,
> +  lib,
> +  stdenv,
> +}:
> +let
> +  pname = "rollo-cups-driver";

As I researched, the package is known to Repology under the name [`rollo-printer`](https://repology.org/projects/?search=rollo) only (and is only packaged by [AUR](https://repology.org/project/rollo-printer/versions) at the time of this writing).  Maybe it is a good idea to call our package also `rollo-printer` (here and the name of the `by-name` directory) so Repology can make the connection more easily.
