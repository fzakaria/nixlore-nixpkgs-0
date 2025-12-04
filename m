From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 19:21:07 +0000
Message-ID: <467858.rc2590286931@nixpkgs.nixlore.dev>
In-Reply-To: <467858.patch.5b57a7da1237@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev> <467858.patch.5b57a7da1237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#discussion_r2590286931
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/frama-c/default.nix b/pkgs/development/ocaml-modules/frama-c/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $OCAMLFIND_DESTDIR
> +    for p in ${framac}/lib/*
> +    do
> +        ln -s $p $OCAMLFIND_DESTDIR/

nit: not sure if nixpkgs is enforcing spacing in shell script but iirc the indentation convention is 2 spaces

lets see what `@vbgl` say
