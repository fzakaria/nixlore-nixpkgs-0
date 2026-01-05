From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move python packages qbisi maintain to finalAttrs
Date: Mon, 05 Jan 2026 10:52:50 +0000
Message-ID: <477064.rc2661085911@nixpkgs.nixlore.dev>
In-Reply-To: <477064.rc2661060905@nixpkgs.nixlore.dev>
References: <477064@nixpkgs.nixlore.dev> <477064.rc2661060905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477064#discussion_r2661085911
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/petsctools/default.nix b/pkgs/development/python-modules/petsctools/default.nix
> @@ -41,13 +41,13 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      pytestCheckHook
>    ]
> -  ++ optional-dependencies.petsc4py;
> +  ++ finalAttrs.optional-dependencies.petsc4py;

Thanks, maybe we have plan to allow refferencing format, build-system, dependencies and optional-dependencies directly in a staging pr? For now, i am not sure about the best practice for migration. So i will mark this pr a draft.
