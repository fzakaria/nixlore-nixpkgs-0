From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.yojson:_2.2.2_=E2=86=92_3.0.0?=
Date: Mon, 15 Dec 2025 14:16:02 +0000
Message-ID: <470071.rc2619617166@nixpkgs.nixlore.dev>
In-Reply-To: <470071.patch.eec6d815c91e@nixpkgs.nixlore.dev>
References: <470071@nixpkgs.nixlore.dev> <470071.patch.eec6d815c91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470071#discussion_r2619617166
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2190,6 +2203,11 @@ let
>  
>          yojson = callPackage ../development/ocaml-modules/yojson { };
>  
> +        yojson_2 = yojson.overrideAttrs (_: {
> +          version = "2.2.2";
> +          __intentionallyOverridingVersion = true;

Out of curiosity, why is this needed? I would never override unintentionally 🤷‍♂️
