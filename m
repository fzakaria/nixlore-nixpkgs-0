From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Tue, 05 Aug 2025 10:28:40 +0000
Message-ID: <430848.rc2253918001@nixpkgs.nixlore.dev>
In-Reply-To: <430848.patch.0d09262e2f92@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.patch.0d09262e2f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2253918001
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
> @@ -19,34 +19,6 @@
>  let
>    pname = "logs";
>    webpage = "https://erratique.ch/software/${pname}";
> -
> -  optional_deps = [

I don't see the reason for removing this. Having it in separate places means that this has to be updated in multiple places which is more error prone.
