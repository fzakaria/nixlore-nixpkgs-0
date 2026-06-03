From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.auditok: migrate to pyproject; use finalAttrs
Date: Wed, 03 Jun 2026 23:52:50 +0000
Message-ID: <527605.rc3352592117@nixpkgs.nixlore.dev>
In-Reply-To: <527605.patch.6973eaacf861@nixpkgs.nixlore.dev>
References: <527605@nixpkgs.nixlore.dev> <527605.patch.6973eaacf861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527605#discussion_r3352592117
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/auditok/default.nix b/pkgs/development/python-modules/auditok/default.nix
> @@ -6,21 +6,24 @@
> [...]
> +  setuptools,
>    unittestCheckHook,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "auditok";
>    version = "0.1.5";

Latest version is https://github.com/amsehili/auditok/releases/tag/v0.4.2
