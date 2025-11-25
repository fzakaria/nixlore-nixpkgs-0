From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] ocamlPackages.{alcotest,algaeff,alsa,ancient,angstrom,ansiterminal,ao,arg-complete,argon2,arp,asai,asetmap,asn1-combinators,awa}: small cleaning
Date: Tue, 25 Nov 2025 12:58:57 +0000
Message-ID: <464722.rc2559904503@nixpkgs.nixlore.dev>
In-Reply-To: <464722.rc2558945032@nixpkgs.nixlore.dev>
References: <464722@nixpkgs.nixlore.dev> <464722.rc2558945032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464722#discussion_r2559904503
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alcotest/default.nix b/pkgs/development/ocaml-modules/alcotest/default.nix
> @@ -11,13 +11,15 @@
> [...]
> +buildDunePackage (finalAttrs: {
>    pname = "alcotest";
>    version = "1.9.1";
>  
> -  src = fetchurl {
> -    url = "https://github.com/mirage/alcotest/releases/download/${version}/alcotest-${version}.tbz";
> -    hash = "sha256-HinDtB1DKQYhBbcj39o6/4a4zvXnx1ANDkkfxf145II=";
> +  src = fetchFromGitHub {

> I think this case is covered in the manual: https://nixos.org/manual/nixpkgs/stable/#sec-language-ocaml-packaging

dannnnng this reminded me that we should really revisit the docs, some stuff there are pretty outdated
