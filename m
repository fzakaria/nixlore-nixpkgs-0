From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove aidalgol
Date: Sun, 12 Oct 2025 08:25:59 +0000
Message-ID: <448386.rc2423403691@nixpkgs.nixlore.dev>
In-Reply-To: <448386.rc2403634618@nixpkgs.nixlore.dev>
References: <448386@nixpkgs.nixlore.dev> <448386.rc2403634618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448386#discussion_r2423403691
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pass-secret-service.nix b/nixos/tests/pass-secret-service.nix
> @@ -1,7 +1,7 @@
>  { pkgs, lib, ... }:
>  {
>    name = "pass-secret-service";
> -  meta.maintainers = [ lib.maintainers.aidalgol ];
> +  meta.maintainers = [ lib.maintainers.jluttine ];

ok
