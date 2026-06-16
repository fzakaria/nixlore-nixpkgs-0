From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/redis: init
Date: Tue, 16 Jun 2026 14:23:07 +0000
Message-ID: <529607.rc3421507095@nixpkgs.nixlore.dev>
In-Reply-To: <529607.patch.97b8f1797332@nixpkgs.nixlore.dev>
References: <529607@nixpkgs.nixlore.dev> <529607.patch.97b8f1797332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529607#discussion_r3421507095
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
> @@ -19,11 +19,7 @@ let
> [...]
>      makeTest {
>        inherit name;
> -      meta.maintainers = [
> -        lib.maintainers.das_j
> -        lib.maintainers.flokli
> -        lib.maintainers.helsinki-Jo
> -      ];
> +      meta.maintainers = lib.teams.redis.members;

If there is any objection with this, just LMK. 
Would also throw #513598 in the ring, so we don't have to use `.members` anymore.
