From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Thu, 29 Jan 2026 17:12:33 +0000
Message-ID: <484655.rc2742686585@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737157442@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737157442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2742686585
X-GitHub-Login: eureka-cpu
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

We're human, we make mistakes and not everyone follows semver rules accordingly. It has happened to me before in Rust. I understand your frustration though, we don't know each other and I'm asking a lot. At the end of the day, you're going to do what you want -- giving my opinion, even if you disagree, is my way of showing that I care.

Not to poke the hive but... you even had a comment saying 1_3 broke a lot of packages from 1_0, a minor update.
