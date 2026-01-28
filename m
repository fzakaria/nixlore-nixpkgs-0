From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.cmdliner:_1.3.0_=E2=86=92_2.1.0?=
Date: Wed, 28 Jan 2026 15:28:19 +0000
Message-ID: <484655.rc2737192161@nixpkgs.nixlore.dev>
In-Reply-To: <484655.rc2737154022@nixpkgs.nixlore.dev>
References: <484655@nixpkgs.nixlore.dev> <484655.rc2737154022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484655#discussion_r2737192161
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uuidm/default.nix b/pkgs/development/ocaml-modules/uuidm/default.nix
> @@ -7,6 +7,7 @@
>    ocamlbuild,
>    topkg,
>    cmdliner,
> +  cmdliner_1,

To be more clear I'm suggesting:
```nix
cmdliner_2_1
cmdliner_1_3 # assuming cmdliner_1 is cmdliner_1_3
```
