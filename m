From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Wed, 28 Jan 2026 21:37:09 +0000
Message-ID: <484655.rc2738718751@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737157442@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737157442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2738718751
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat/generic.nix b/pkgs/development/ocaml-modules/ocamlformat/generic.nix
> @@ -65,7 +65,7 @@ rec {
>          "0.9.0";
>    };
>  
> -  cmdliner_v = if lib.versionAtLeast version "0.21.0" then cmdliner_1_1 else cmdliner_1_0;
> +  cmdliner_v = if lib.versionAtLeast version "0.21.0" then cmdliner_1 else cmdliner_1_0;

Again no, in case there is a release `1.4` (who knows…), you don’t want to commit to an over-specific name.
