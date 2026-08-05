From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wheelMetadataVersionPatchHook: init
Date: Wed, 05 Aug 2026 00:36:47 +0000
Message-ID: <549344.rc3717129071@nixpkgs.nixlore.dev>
In-Reply-To: <549344.patch.d7fe69502cb6@nixpkgs.nixlore.dev>
References: <549344@nixpkgs.nixlore.dev> <549344.patch.d7fe69502cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549344#discussion_r3717129071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh
> @@ -0,0 +1,60 @@
> +# Setup hook for patching version metadata of python packages.
> +# mostly following `python-relax-deps-hook` implementation
> +# shellcheck shell=bash
> +
> +echo "Sourcing pyproject-version-patch-hook.sh"

```suggestion
echo "Sourcing wheel-metadata-version-patch-hook.sh"
```
