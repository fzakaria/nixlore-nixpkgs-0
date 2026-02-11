From: "Halbaroth" <Halbaroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo-free: 2.4.3 and ocamlPackages.ocplib-simplex: 0.4.1
Date: Wed, 11 Feb 2026 12:01:39 +0000
Message-ID: <488760.rc2792897935@nixpkgs.nixlore.dev>
In-Reply-To: <488760.rc2789208949@nixpkgs.nixlore.dev>
References: <488760@nixpkgs.nixlore.dev> <488760.rc2789208949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488760#discussion_r2792897935
X-GitHub-Login: Halbaroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix b/pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hash = "sha256-bhlTBpJg031x2lUjwuVrhQgOGmDLW/+0naN8wRjv6i4=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  propagatedBuildInputs = [
> +    ocaml
> +    findlib

I moved `ocaml` and `findlib` in `nativeBuildInputs` as we need them to build the package.
