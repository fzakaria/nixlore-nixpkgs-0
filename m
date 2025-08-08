From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Fri, 08 Aug 2025 09:06:36 +0000
Message-ID: <430848.rc2262381029@nixpkgs.nixlore.dev>
In-Reply-To: <430848.rc2262360976@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.rc2262360976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2262381029
X-GitHub-Login: toastal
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

for some reason, I didn’t read this as `ocamlPackages.result`. You are right.
