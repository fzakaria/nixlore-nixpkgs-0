From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colibri2: init at 0.6
Date: Fri, 31 Jul 2026 08:52:01 +0000
Message-ID: <535648.rc3689238205@nixpkgs.nixlore.dev>
In-Reply-To: <535648.rc3688270150@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev> <535648.rc3688270150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648#discussion_r3689238205
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mlcuddidl/default.nix b/pkgs/development/ocaml-modules/mlcuddidl/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ocaml,
> +  findlib,
> +  camlidl,
> +  m4,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ocaml${ocaml.version}-mlcuddidl";

On the library's homepage, it is called MLCuddIDL: https://pop-art.inrialpes.fr/people/bjeannet/mlxxxidl-forge/mlcuddidl/index.html
Besides, there is already an OCaml Cudd library packaged: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/cudd/default.nix
