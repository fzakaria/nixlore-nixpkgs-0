From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-pds: init at 6.55
Date: Sat, 08 Nov 2025 05:45:41 +0000
Message-ID: <459560.rc2506282305@nixpkgs.nixlore.dev>
In-Reply-To: <459560@nixpkgs.nixlore.dev>
References: <459560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459560#discussion_r2506282305
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1663,6 +1663,8 @@ let
>  
>          pcap-format = callPackage ../development/ocaml-modules/pcap-format { };
>  
> +        pds = callPackage ../development/ocaml-modules/pds { };

This does not belong to `ocamlPackages`. Please move it to `pkgs/by-name/`.
