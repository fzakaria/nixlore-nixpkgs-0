From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.curl(_lwt): init at 0.10.0, mark ocurl as deprecated
Date: Fri, 16 Jan 2026 20:20:39 +0000
Message-ID: <480692.rc2699854553@nixpkgs.nixlore.dev>
In-Reply-To: <480692.patch.0ec268bb40e6@nixpkgs.nixlore.dev>
References: <480692@nixpkgs.nixlore.dev> <480692.patch.0ec268bb40e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480692#discussion_r2699854553
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -355,6 +355,11 @@ let
>  
>          cudf = callPackage ../development/ocaml-modules/cudf { };
>  
> +        curl = callPackage ../development/ocaml-modules/curl {
> +          inherit (pkgs) curl;

You also need to fix the input to `ocurl`.
