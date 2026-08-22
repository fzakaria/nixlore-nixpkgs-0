From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.jsont: 0.2.0 -> 0.3.0
Date: Sat, 22 Aug 2026 17:57:18 +0000
Message-ID: <552968.rc3836653815@nixpkgs.nixlore.dev>
In-Reply-To: <552968.patch.6b4f2f7a4d15@nixpkgs.nixlore.dev>
References: <552968@nixpkgs.nixlore.dev> <552968.patch.6b4f2f7a4d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552968#discussion_r3836653815
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/jsont/default.nix b/pkgs/development/ocaml-modules/jsont/default.nix
> @@ -13,13 +13,13 @@
>  
>  buildTopkgPackage rec {

Please use `finalAttrs` instead of `rec`
