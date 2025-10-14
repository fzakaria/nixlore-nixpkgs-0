From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Tue, 14 Oct 2025 14:17:25 +0000
Message-ID: <451074.rc2429378057@nixpkgs.nixlore.dev>
In-Reply-To: <451074.rc2426607348@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.rc2426607348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2429378057
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -50,9 +47,11 @@ let
>      pyyaml # (at least for) PyrateWorkbench
>      scipy
>      shiboken6
> +    netgen-mesher

upstream decide to merge the pull request https://github.com/FreeCAD/FreeCAD/pull/23387 by v1.2.
The patch url https://github.com/FreeCAD/FreeCAD/pull/23387/commits/71e73f18133ca3cb28305ad24fc3e881eef95915.patch should be stable if no further change are made. Can i use fetchpatch here? (This avoid adding extra files to nixpkgs and indexing patch)
