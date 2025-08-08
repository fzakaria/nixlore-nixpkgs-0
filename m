From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.logs:_0.8.0_=E2=86=92_0.9.0;_refa?= =?utf-8?q?ctor_to_buildTokpkg?=
Date: Fri, 08 Aug 2025 22:20:11 +0000
Message-ID: <430848.rc2264072568@nixpkgs.nixlore.dev>
In-Reply-To: <430848.rc2253920124@nixpkgs.nixlore.dev>
References: <430848@nixpkgs.nixlore.dev> <430848.rc2253920124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430848#discussion_r2264072568
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
> @@ -16,21 +16,17 @@
>    lwtSupport ? true,
>    cmdlinerSupport ? true,
>  }:
> -let
> -  pname = "logs";
> -  webpage = "https://erratique.ch/software/${pname}";
> -in

It's reasonably common, maybe not as common in code recently written, but I don't necessarily see a compelling reason to migrate existing code away from it.
