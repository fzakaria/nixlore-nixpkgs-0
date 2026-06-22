From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: 3.24.6 -> 3.25.2; bulk upgrade of petsc related packages
Date: Mon, 22 Jun 2026 20:55:49 +0000
Message-ID: <519873.rc3455380600@nixpkgs.nixlore.dev>
In-Reply-To: <519873.patch.b594b57d3792@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev> <519873.patch.b594b57d3792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873#discussion_r3455380600
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firedrake-ufl/default.nix b/pkgs/development/python-modules/firedrake-ufl/default.nix
> @@ -0,0 +1,12 @@
> +{
> +  fenics-ufl,
> +}:
> +
> +fenics-ufl.overrideAttrs (oldAttrs: rec {

Could they not use the same version?
