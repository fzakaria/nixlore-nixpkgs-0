From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.goblint-cil: 2.1.1 -> 2.2.1
Date: Mon, 30 Nov 2026 16:48:04 +0000
Message-ID: <594879.rc4742433937@nixpkgs.nixlore.dev>
In-Reply-To: <594879.rc4737305967@nixpkgs.nixlore.dev>
References: <594879@nixpkgs.nixlore.dev> <594879.rc4737305967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594879#discussion_r4742433937
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/goblint-cil/default.nix b/pkgs/development/ocaml-modules/goblint-cil/default.nix
> @@ -25,13 +26,21 @@ buildDunePackage (finalAttrs: {
> [...]
>      tag = finalAttrs.version;
> -    hash = "sha256-nfu8LqTNyx/pkTlAHSay8q3KSYQ+asNAnnZjPUhkNwg=";
> +    hash = "sha256-Od7C20us25UCJXbOZOpOlWbDA3hI3vU3BXY87/a9oL4=";
>    };
>  
> +  postPatch = ''
> +    for f in lib/perl5/App/Cilly.pm.in src/cilversion.ml \
> +             doc/html/cil/header.html doc/html/cil/index.html; do

seems they do have release artifacts https://github.com/goblint/cil/releases/tag/2.2.1
