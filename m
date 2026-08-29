From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sat, 29 Aug 2026 22:19:07 +0000
Message-ID: <557740.rc3887826538@nixpkgs.nixlore.dev>
In-Reply-To: <557740.patch.afac496a22be@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.patch.afac496a22be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3887826538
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

I'd remove this comment in the version bump commit - more accurate as that change actually is part of the version bump.
