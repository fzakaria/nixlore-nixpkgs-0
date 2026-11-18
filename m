From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omd: 1.3.4 -> 2.0.0.alpha4
Date: Wed, 18 Nov 2026 15:29:34 +0000
Message-ID: <589518.rc4616473003@nixpkgs.nixlore.dev>
In-Reply-To: <589518.patch.9f8631347a46@nixpkgs.nixlore.dev>
References: <589518@nixpkgs.nixlore.dev> <589518.patch.9f8631347a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589518#discussion_r4616473003
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/omd/default.nix b/pkgs/development/ocaml-modules/omd/default.nix
> @@ -1,24 +1,43 @@
> [...]
> -    url = "https://github.com/ocaml/omd/releases/download/${finalAttrs.version}/omd-${finalAttrs.version}.tbz";
> -    hash = "sha256-YCPhZCYx8I9njrVyWCCHnte7Wj/+53fN7evCjB+F+ts=";
> +    rev = finalAttrs.version;
>    };
>  
>    preBuild = ''
>      substituteInPlace src/dune --replace "bytes)" ")"
>    '';

This should not be there in the `omd_2` derivation.
