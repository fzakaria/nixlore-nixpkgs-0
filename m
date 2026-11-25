From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omd: 1.3.4 -> 2.0.0.alpha4
Date: Wed, 25 Nov 2026 05:56:40 +0000
Message-ID: <589518.rc4690974085@nixpkgs.nixlore.dev>
In-Reply-To: <589518.patch.9f8631347a46@nixpkgs.nixlore.dev>
References: <589518@nixpkgs.nixlore.dev> <589518.patch.9f8631347a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589518#discussion_r4690974085
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/omd/default.nix b/pkgs/development/ocaml-modules/omd/default.nix
> @@ -1,24 +1,44 @@
> [...]
> +      {
> +        "2.0.0.alpha4" = "sha256-5eZitDaNKSkLOsyPf5g5v9wdZZ3iVQGu8Ot4FHZZ3AI=";
> +        "1.3.2" = "sha256-PeEWqHgdajSxoi5G4TfyV1S3RRfilYlcttTxQ0xhyE4=";
> +      }
> +      ."${finalAttrs.version}";
>  
> -  src = fetchurl {
> -    url = "https://github.com/ocaml/omd/releases/download/${finalAttrs.version}/omd-${finalAttrs.version}.tbz";

Why do you change this? I think you should leave the derivation for `omd` unchanged (i.e. same hash before and after your PR).
