From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: Add missing datasets dependency for local "transformers" text-to-speech (TTS)
Date: Mon, 13 Apr 2026 20:18:02 +0000
Message-ID: <509699.rc3075572038@nixpkgs.nixlore.dev>
In-Reply-To: <509699.rc3075520602@nixpkgs.nixlore.dev>
References: <509699@nixpkgs.nixlore.dev> <509699.rc3075520602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509699#discussion_r3075572038
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasets/3.nix b/pkgs/development/python-modules/datasets/3.nix
> @@ -0,0 +1,85 @@
> [...]
> +  pandas,
> +  pyarrow,
> +  pyyaml,
> +  requests,
> +  tqdm,
> +  xxhash,
> +}:
> +buildPythonPackage rec {

done. i also applied the same change to the default.nix (from which i copied the Nix code)
