From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.selfies: init at 2.2.0
Date: Tue, 01 Sep 2026 13:37:44 +0000
Message-ID: <558766.rc3904661815@nixpkgs.nixlore.dev>
In-Reply-To: <558766.patch.3e8bce5d5829@nixpkgs.nixlore.dev>
References: <558766@nixpkgs.nixlore.dev> <558766.patch.3e8bce5d5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558766#discussion_r3904661815
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selfies/default.nix b/pkgs/development/python-modules/selfies/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  pytestCheckHook,
> +  rdkit,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```
We try to use this pattern instead of `rec` when possible.
