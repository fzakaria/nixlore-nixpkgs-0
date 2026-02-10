From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo-free: 2.4.3 and ocamlPackages.ocplib-simplex: 0.4.1
Date: Tue, 10 Feb 2026 17:06:16 +0000
Message-ID: <488760.rc2789202151@nixpkgs.nixlore.dev>
In-Reply-To: <488760.patch.d520389055d3@nixpkgs.nixlore.dev>
References: <488760@nixpkgs.nixlore.dev> <488760.patch.d520389055d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488760#discussion_r2789202151
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -32,6 +32,8 @@ let
>  
>          alsa = callPackage ../development/ocaml-modules/alsa { };
>  
> +        alt-ergo-free = callPackage ../development/ocaml-modules/alt-ergo-free { };

This does not belong to the `ocamlPackages` set.
