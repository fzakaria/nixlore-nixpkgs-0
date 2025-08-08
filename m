From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Fri, 08 Aug 2025 08:58:26 +0000
Message-ID: <430848.rc2262360976@nixpkgs.nixlore.dev>
In-Reply-To: <430848.patch.0d09262e2f92@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.patch.0d09262e2f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2262360976
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
> @@ -3,85 +3,77 @@
> [...]
> -    nativeBuildInputs = [
> -      ocaml
> -      findlib
> -      ocamlbuild
> -      topkg
> -    ];
> -    buildInputs = [ topkg ] ++ optional_buildInputs;
> -    propagatedBuildInputs = [ result ];

Removing this line is wrong.
