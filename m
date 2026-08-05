From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wheelMetadataVersionPatchHook: init
Date: Wed, 05 Aug 2026 00:49:51 +0000
Message-ID: <549344.rc3717172452@nixpkgs.nixlore.dev>
In-Reply-To: <549344.patch.d7fe69502cb6@nixpkgs.nixlore.dev>
References: <549344@nixpkgs.nixlore.dev> <549344.patch.d7fe69502cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549344#discussion_r3717172452
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -505,6 +505,19 @@ in
> [...]
> +    makePythonHook {
> +      name = "wheel-metadata-version-patch-hook.sh";
> +      substitutions = {
> +        inherit pythonInterpreter pythonSitePackages wheel;
> +      };
> +      meta = {
> +        maintainers = [ lib.maintainers.dotlambda ];
> +      };

I coped this from `pyprojectVersionPatchHook`, and because it would replace it, i keep you as maintainer. I think you have more expertise than me anyway!
