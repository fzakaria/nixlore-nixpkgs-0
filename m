From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Wed, 18 Nov 2026 08:32:43 +0000
Message-ID: <456982.rc4611063911@nixpkgs.nixlore.dev>
In-Reply-To: <456982.rc4606301157@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.rc4606301157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4611063911
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  buildPythonPackage,
> +  setuptools,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "dfir_ntfs";

This change might not pass https://github.com/NixOS/nixpkgs/blob/cd666725699c0e8be1186054d50436d2d778db15/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-retrieve.py AKA `pythonMetadataCheckPhase`.
