From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Wed, 28 Jan 2026 23:23:16 +0000
Message-ID: <484655.rc2739021468@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737137807@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737137807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2739021468
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/get-activity/default.nix b/pkgs/development/ocaml-modules/get-activity/default.nix
> @@ -37,5 +37,6 @@ buildDunePackage rec {
>      license = lib.licenses.mit;
>      changelog = "https://github.com/tarides/get-activity/releases/tag/${version}";
>      maintainers = with lib.maintainers; [ zazedd ];
> +    broken = true; # Not compatible with cmdliner ≥ 2.0

I was assuming the package wasn't broken at version 1.3, can you just use `cmdliner_1_3` instead of marking it as broken due to `cmdliner_2_1`? It was a genuine question
