From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql_13: drop as it's EOL
Date: Mon, 17 Nov 2025 12:11:52 +0000
Message-ID: <462543.rc2533827086@nixpkgs.nixlore.dev>
In-Reply-To: <462543.patch.a3f56d583f37@nixpkgs.nixlore.dev>
References: <462543@nixpkgs.nixlore.dev> <462543.patch.a3f56d583f37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462543#discussion_r2533827086
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -232,7 +232,6 @@ The upgrade process is:
>    5. After the upgrade it's advisable to analyze the new cluster:
> 
>         - For PostgreSQL ≥ 14, use the `vacuumdb` command printed by the upgrades script.
> -       - For PostgreSQL < 14, run (as `su -l postgres` in the [](#opt-services.postgresql.dataDir), in this example {file}`/var/lib/postgresql/13`):

Nit, but I think we could just drop the `For PostgreSQL >= 14` part.
