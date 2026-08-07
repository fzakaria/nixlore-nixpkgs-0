From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{smbc, nunchaku}: init
Date: Fri, 07 Aug 2026 18:58:46 +0000
Message-ID: <545598.rc3738105961@nixpkgs.nixlore.dev>
In-Reply-To: <545598.rc3738096531@nixpkgs.nixlore.dev>
References: <545598@nixpkgs.nixlore.dev> <545598.rc3738096531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545598#discussion_r3738105961
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smbc/default.nix b/pkgs/development/ocaml-modules/smbc/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  passthru = {
> +    inherit tip-parser;
> +  };
> +
> +  meta = {
> +    description = "Experimental model finder/SMT solver for functional programming.";
> +    homepage = "https://nunchaku-inria.github.io/nunchaku/";

also this seems awfully old (last commit 4 yrs ago) and probably not a good idea to add as a leaf to nixpkgs
