From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opam: 2.3.0 -> 2.4.1
Date: Fri, 18 Jul 2025 15:59:58 +0000
Message-ID: <426371.rc2216400270@nixpkgs.nixlore.dev>
In-Reply-To: <426371.patch.d1cc99704575@nixpkgs.nixlore.dev>
References: <426371@nixpkgs.nixlore.dev> <426371.patch.d1cc99704575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426371#discussion_r2216400270
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/patch/default.nix b/pkgs/development/ocaml-modules/patch/default.nix
> @@ -9,15 +9,15 @@
> [...]
> +  minimalOCamlVersion = "4.08";
>  
>    src = fetchFromGitHub {
>      owner = "hannesm";
>      repo = "patch";
>      tag = "v${version}";
> -    hash = "sha256-xqcUZaKlbyXF2//MbCom7/pGA2ej6KHYI3rizXwoqTY=";
> +    hash = "sha256-teDftt4UXeWOwyUQm09+72n/QEce/452xCwHM/cv++U=";

i get a hash mismatch for this

```suggestion
    hash = "sha256-WIleUxfGp8cvQHYAyRRI6S/MSP4u0BbEyAqlRxCb/To=";
```
