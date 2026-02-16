From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.menhir:_20250903_=E2=86=92_202602?= =?utf-8?q?03?=
Date: Mon, 16 Feb 2026 20:27:50 +0000
Message-ID: <490969.rc2813945950@nixpkgs.nixlore.dev>
In-Reply-To: <490969.patch.c54ee72442e6@nixpkgs.nixlore.dev>
References: <490969@nixpkgs.nixlore.dev> <490969.patch.c54ee72442e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490969#discussion_r2813945950
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dolmen/default.nix b/pkgs/development/ocaml-modules/dolmen/default.nix
> @@ -27,7 +25,8 @@ buildDunePackage (finalAttrs: {
>      hmap
>    ];
>  
> -  doCheck = true;
> +  # Tests fail with menhir ≥ 20260122
> +  doCheck = false;

FYI, it would be fixed by https://github.com/Gbury/dolmen/pull/255
