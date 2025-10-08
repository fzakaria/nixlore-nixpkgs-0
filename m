From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hol: update to kananaskis-14 -> trindemossen-2
Date: Wed, 08 Oct 2025 13:34:27 +0000
Message-ID: <449915.rc2413885480@nixpkgs.nixlore.dev>
In-Reply-To: <449915.patch.180a7c63b1f0@nixpkgs.nixlore.dev>
References: <449915@nixpkgs.nixlore.dev> <449915.patch.180a7c63b1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449915#discussion_r2413885480
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
> @@ -29,8 +29,8 @@ stdenv.mkDerivation {
>    name = "${pname}-${version}";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/hol/hol/${longVersion}/${holsubdir}.tar.gz";
> -    sha256 = "6Mc/qsEjzxGqzt6yP6x/1Tmqpwc1UDGlwV1Gl+4pMsY=";
> +    url = "https://github.com/HOL-Theorem-Prover/HOL/releases/download/trindemossen-2/hol-trindemossen-2.tar.gz";
> +    sha256 = "sha256-Ciy6IaB7LqwKlZOnEw1H1IcVoSL/bfbQxoWPcZD3H3w=";

```suggestion
    hash = "sha256-Ciy6IaB7LqwKlZOnEw1H1IcVoSL/bfbQxoWPcZD3H3w=";
```
The `sha256` [hash attribute](https://wiki.nixos.org/wiki/Nix_Hash) in fixed-output derivations has been replaced by the new `hash` attribute, which encourages the use of [SRI hashes](https://www.w3.org/TR/SRI/).
