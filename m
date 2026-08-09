From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.camlimages: drop camlimages.lablgtk2
Date: Sun, 09 Aug 2026 14:28:11 +0000
Message-ID: <544866.rc3744119182@nixpkgs.nixlore.dev>
In-Reply-To: <544866.patch.93186429f2bf@nixpkgs.nixlore.dev>
References: <544866@nixpkgs.nixlore.dev> <544866.patch.93186429f2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544866#discussion_r3744119182
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camlimages/default.nix b/pkgs/development/ocaml-modules/camlimages/default.nix
> @@ -31,17 +28,15 @@ buildDunePackage (finalAttrs: {
> [...]
>    meta = {
>      branch = "5.0";
> -    inherit (finalAttrs.src.meta) homepage;
> +    homepage = "https://gitlab.com/camlspotter/camlimages";
>      description = "OCaml image processing library";
>      license = lib.licenses.lgpl2;
>      maintainers = [
> -      lib.maintainers.vbgl

stray change?
