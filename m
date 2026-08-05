From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wheelMetadataVersionPatchHook: init
Date: Wed, 05 Aug 2026 00:42:18 +0000
Message-ID: <549344.rc3717148276@nixpkgs.nixlore.dev>
In-Reply-To: <549344.rc3717129071@nixpkgs.nixlore.dev>
References: <549344@nixpkgs.nixlore.dev> <549344.rc3717129071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549344#discussion_r3717148276
X-GitHub-Login: Sigmanificient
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

already done!
