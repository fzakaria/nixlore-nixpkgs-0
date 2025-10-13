From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Mon, 13 Oct 2025 15:25:42 +0000
Message-ID: <451074.rc2426666247@nixpkgs.nixlore.dev>
In-Reply-To: <451074.rc2426607348@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.rc2426607348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2426666247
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

the old freecad configuration ~/.config/FreeCAD take priority.
either remove ~/.config/FreeCAD or manualy uncheck 'Legacy Netgen' by
switch to FEM mode, then choose Edit -> Preferences -> FEM -> Netgen -> uncheck Legacy Netgen
https://github.com/user-attachments/assets/82bccabe-5e5d-4082-a40f-9d242b12e621
