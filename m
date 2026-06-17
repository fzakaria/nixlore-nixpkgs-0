From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-revise: 0.7.0-unstable-2025-01-28 -> 0.8.0
Date: Wed, 17 Jun 2026 06:37:33 +0000
Message-ID: <522830.rc3426075737@nixpkgs.nixlore.dev>
In-Reply-To: <522830.rc3422859474@nixpkgs.nixlore.dev>
References: <522830@nixpkgs.nixlore.dev> <522830.rc3422859474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522830#discussion_r3426075737
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
> @@ -2,27 +2,32 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "git-revise";
> -  version = "0.7.0-unstable-2025-01-28";
> -  format = "setuptools";
> +  version = "0.8.0-unstable-2026-03-02";

Switched to the latest release
