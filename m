From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gershwin-system: init at 0-unstable-2026-08-19
Date: Mon, 24 Aug 2026 22:46:35 +0000
Message-ID: <556229.rc3848085455@nixpkgs.nixlore.dev>
In-Reply-To: <556229.rc3848035251@nixpkgs.nixlore.dev>
References: <556229@nixpkgs.nixlore.dev> <556229.rc3848035251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556229#discussion_r3848085455
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gershwin-system/package.nix b/pkgs/by-name/ge/gershwin-system/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  clangStdenv,
> +  fetchFromGitHub,
> +  gnustep-back,
> +  lib,
> +  wrapGNUstepAppsHook,
> +}:
> +
> +clangStdenv.mkDerivation {

I initially added clangStdenv because I'm building a bunch of other Gershwin stuff and it tends to like that builder more than any other. That said, as we've established, this package really doesn't do anything other than copy some files, so I think we're safe to ditch it.
