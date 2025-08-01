From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.wasmcert: init at 2.1.0
Date: Fri, 01 Aug 2025 07:42:32 +0000
Message-ID: <429920.rc2247226430@nixpkgs.nixlore.dev>
In-Reply-To: <429920.patch.2c355cc4dcf2@nixpkgs.nixlore.dev>
References: <429920@nixpkgs.nixlore.dev> <429920.patch.2c355cc4dcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429920#discussion_r2247226430
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/wasmcert/default.nix b/pkgs/development/coq-modules/wasmcert/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  lib,
> +  mkCoqDerivation,
> +  callPackage,
> +  which,
> +  coq,
> +  flocq,
> +  parseque,
> +  mathcomp-ssreflect,

If you're not using `order.v` or `all_ssreflect.v`, you may prefer `mathcomp-boot` instead of `mathcomp-ssreflect`. That will save computation time with the future 2.5.0.
