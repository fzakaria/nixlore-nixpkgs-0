From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opam: 2.4.1 -> 2.5.0
Date: Fri, 05 Dec 2025 14:06:53 +0000
Message-ID: <465605.rc2592816295@nixpkgs.nixlore.dev>
In-Reply-To: <465605.patch.ee68d7c6eeae@nixpkgs.nixlore.dev>
References: <465605@nixpkgs.nixlore.dev> <465605.patch.ee68d7c6eeae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465605#discussion_r2592816295
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/oui/default.nix b/pkgs/development/ocaml-modules/oui/default.nix
> @@ -15,15 +15,15 @@
>  
>  buildDunePackage (finalAttrs: {
>    pname = "oui";
> -  version = "0-unstable-2025-10-08";
> +  version = "0-unstable-2025-12-02";
>  
> -  minimalOCamlVersion = "4.10";
> +  minimalOCamlVersion = "4.11";

Can you please fix the value of `minimalOCamlVersion`?

>   not (String.starts_with ~prefix:"/usr/lib/" path)

https://github.com/OCamlPro/ocaml-universal-installer/blob/202dae889c4850674f7b40ca8d541f98afa2ba0f/src/oui_lib/otool.ml#L19

>     Since 4.13

https://ocaml.org/manual/5.3/api/String.html#VALstarts_with
