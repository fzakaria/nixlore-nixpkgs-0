From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocamlPackages.raven: init at 1.0.0_alpha2
Date: Fri, 31 Oct 2025 13:33:30 +0000
Message-ID: <445206.rc2481437370@nixpkgs.nixlore.dev>
In-Reply-To: <445206.patch.0d2ead2b7a5e@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev> <445206.patch.0d2ead2b7a5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206#discussion_r2481437370
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/raven/nx.nix b/pkgs/development/ocaml-modules/raven/nx.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    camlzip
> +    ctypes
> +    ctypes-foreign
> +    integers
> +    mdx
> +    openblas.dev

this is deliberate as openblas is required in other raven packages down the dependency chain
