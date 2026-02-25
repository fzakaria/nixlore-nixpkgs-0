From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.curl(_lwt): init at 0.10.0, mark ocurl as deprecated
Date: Wed, 25 Feb 2026 11:06:21 +0000
Message-ID: <480692.rc2852365181@nixpkgs.nixlore.dev>
In-Reply-To: <480692.rc2699854553@nixpkgs.nixlore.dev>
References: <480692@nixpkgs.nixlore.dev> <480692.rc2699854553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480692#discussion_r2852365181
X-GitHub-Login: vog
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

Fixed.
