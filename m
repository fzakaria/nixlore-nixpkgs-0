From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omd: 1.3.4 -> 2.0.0.alpha4
Date: Wed, 18 Nov 2026 15:51:11 +0000
Message-ID: <589518.rc4616806115@nixpkgs.nixlore.dev>
In-Reply-To: <589518.patch.9f8631347a46@nixpkgs.nixlore.dev>
References: <589518@nixpkgs.nixlore.dev> <589518.patch.9f8631347a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589518#discussion_r4616806115
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/omd/default.nix b/pkgs/development/ocaml-modules/omd/default.nix
> @@ -1,24 +1,43 @@
> [...]
> +  buildInputs = [
> +    dune-build-info
> +    uunf
> +    uucp
> +    uutf
> +  ];
> +  doCheck = true;
> +  checkInputs = [ ppx_expect ];

This is not needed for `omd` < 2.
