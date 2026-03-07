From: "GNUqb114514" <GNUqb114514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.foundrytools: init at 0.1.5
Date: Sat, 07 Mar 2026 22:46:23 +0000
Message-ID: <483275.rc2900748511@nixpkgs.nixlore.dev>
In-Reply-To: <483275.rc2900687146@nixpkgs.nixlore.dev>
References: <483275@nixpkgs.nixlore.dev> <483275.rc2900687146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483275#discussion_r2900748511
X-GitHub-Login: GNUqb114514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foundrytools/default.nix b/pkgs/development/python-modules/foundrytools/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ufolib2,
> +  fetchFromGitHub,
> +  ufo-extractor,
> +  pytestCheckHook,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "foundrytools";
> +  version = "0.1.5"; # NEWER AVAILABLE: 0.1.6

This doesn't work because the library afdko is too old.
