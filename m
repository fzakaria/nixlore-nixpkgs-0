From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: 3.24.6 -> 3.25.2; bulk upgrade of petsc related packages
Date: Tue, 23 Jun 2026 01:40:35 +0000
Message-ID: <519873.rc3456469816@nixpkgs.nixlore.dev>
In-Reply-To: <519873.rc3455391019@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev> <519873.rc3455391019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873#discussion_r3456469816
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firedrake/default.nix b/pkgs/development/python-modules/firedrake/default.nix
> @@ -118,9 +117,6 @@ buildPythonPackage (finalAttrs: {
>      rtree
>      scipy
>      sympy
> -    # vtk optional required by IO module, we can make it a hard dependency in nixpkgs,
> -    # see https://github.com/firedrakeproject/firedrake/pull/4713
> -    vtk

just respect upstream and treat vtk as optional dependency.
