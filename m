From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Mon, 18 Aug 2025 19:01:37 +0000
Message-ID: <428568.rc2283203206@nixpkgs.nixlore.dev>
In-Reply-To: <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev> <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2283203206
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,32 @@
> [...]
> +`system.stateVersion = 25.11;`) will be automatically migrated to VectorChord.
> +Note that this migration is not reversible, so database dumps should be created
> +if desired.
> +
> +See [Immich documentation][vectorchord-migration-docs] for more details about
> +the automatic migration.
> +
> +To complete migration, `pgvecto-rs` should be removed from the database

```suggestion
After a successful migration, `pgvecto-rs` should be removed from the database
```
