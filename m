From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.uring:_0.9_=E2=86=92_2.7.0?=
Date: Mon, 29 Sep 2025 12:09:29 +0000
Message-ID: <446782.rc2387709680@nixpkgs.nixlore.dev>
In-Reply-To: <446782.rc2387198691@nixpkgs.nixlore.dev>
References: <446782@nixpkgs.nixlore.dev> <446782.rc2387198691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446782#discussion_r2387709680
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
> @@ -1,5 +1,7 @@
>  {
>    lib,
> +  ocaml,
> +  version ? if lib.versionAtLeast ocaml.version "5.1" then "2.7.0" else "0.7",

derp…
