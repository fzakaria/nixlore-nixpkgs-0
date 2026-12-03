From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgt-calc: clean up dependencies and metadata
Date: Thu, 03 Dec 2026 13:00:36 +0000
Message-ID: <596682.rc4785036792@nixpkgs.nixlore.dev>
In-Reply-To: <596682.patch.6a0c6c2348ea@nixpkgs.nixlore.dev>
References: <596682@nixpkgs.nixlore.dev> <596682.patch.6a0c6c2348ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596682#discussion_r4785036792
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
> @@ -15,27 +16,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>  
> -  patches = [
> -  ];
> -
>    build-system = with python3Packages; [
> +    hatch-vcs
>      hatchling
> +    setuptools-scm

Oof, I should have caught that during my initial review.
