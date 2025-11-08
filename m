From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-pds: init at 6.55
Date: Sat, 08 Nov 2025 12:00:31 +0000
Message-ID: <459560.rc2506875412@nixpkgs.nixlore.dev>
In-Reply-To: <459560.rc2506282305@nixpkgs.nixlore.dev>
References: <459560@nixpkgs.nixlore.dev> <459560.rc2506282305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459560#discussion_r2506875412
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1663,6 +1663,8 @@ let
>  
>          pcap-format = callPackage ../development/ocaml-modules/pcap-format { };
>  
> +        pds = callPackage ../development/ocaml-modules/pds { };

@vbgl @balsoft I'm going with `ocamlPackages` because it's also a dependency of another `opam` package called [hll](https://opam.ocaml.org/packages/hll/) (which I plan to package).
