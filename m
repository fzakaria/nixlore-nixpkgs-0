From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis, valkey: migrate to runTest, simplify
Date: Tue, 25 Aug 2026 10:37:58 +0000
Message-ID: <555612.rc3852141610@nixpkgs.nixlore.dev>
In-Reply-To: <555612.rc3838216870@nixpkgs.nixlore.dev>
References: <555612@nixpkgs.nixlore.dev> <555612.rc3838216870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555612#discussion_r3852141610
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/redis.nix b/nixos/tests/redis.nix
> @@ -1,84 +1,73 @@
> [...]
> -      meta.maintainers = lib.teams.redis.members;
> -
> -      nodes = {
> -        machine =
> -          { lib, ... }:
> +in
> +{
> +  name = mkTestName package;

I would prefer that in a separate PR as well, maybe i will open follow up after this one is merged.
