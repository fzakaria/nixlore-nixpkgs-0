From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Tue, 17 Nov 2026 09:10:58 +0000
Message-ID: <456982.rc4597464155@nixpkgs.nixlore.dev>
In-Reply-To: <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4597464155
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  buildPythonPackage,
> +  setuptools,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {

Nowadays using `finalAttrs: ` pattern is much more common, and has benefits that might be relevant in the future.
