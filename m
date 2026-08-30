From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sun, 30 Aug 2026 12:18:40 +0000
Message-ID: <557740.rc3889341431@nixpkgs.nixlore.dev>
In-Reply-To: <557740.rc3887826538@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.rc3887826538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3889341431
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eartag/package.nix b/pkgs/by-name/ea/eartag/package.nix
> @@ -78,20 +78,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>  
>    meta = {
>      homepage = "https://gitlab.gnome.org/World/eartag";
>      description = "Simple music tag editor";
>      changelog = "https://gitlab.gnome.org/World/eartag/-/releases/${finalAttrs.version}";
> -    # This seems to be using ICU license but we're flagging it to MIT license
> -    # since ICU license is a modified version of MIT and to prevent it from
> -    # being incorrectly identified as unfree software.

> It's not really part of the version bump. The license has been updated with [gitlab.gnome.org/World/eartag/-/commit/c13ac6d1c141655d862a1c9e8960cdb3972e0c50](https://gitlab.gnome.org/World/eartag/-/commit/c13ac6d1c141655d862a1c9e8960cdb3972e0c50) over 2 years ago.

Good, thanks for catching this. If so, to further emphasize this is not part of the version bump, fix the license in a commit that is prior to the version bump.
