From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove aidalgol
Date: Sat, 04 Oct 2025 01:03:49 +0000
Message-ID: <448386.rc2403634618@nixpkgs.nixlore.dev>
In-Reply-To: <448386.patch.9bf50ebcdfff@nixpkgs.nixlore.dev>
References: <448386@nixpkgs.nixlore.dev> <448386.patch.9bf50ebcdfff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448386#discussion_r2403634618
X-GitHub-Login: SomeoneSerge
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

@jluttine could you confirm this is ok?
