From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Fri, 14 Aug 2026 07:45:05 +0000
Message-ID: <548837.rc3781984132@nixpkgs.nixlore.dev>
In-Reply-To: <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3781984132
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sstorytime.nix b/nixos/modules/services/web-apps/sstorytime.nix
> @@ -0,0 +1,255 @@
> [...]
> +      };
> +      default = { };
> +      example = {
> +        POSTGRESQL_URI = "postgresql://sstoryline@/sstoryline?host=/run/postgresql";
> +      };
> +      description = ''
> +        Environment for the service and {command}`sstorytime-run`.
> +        Null values are omitted. Upstream reads `POSTGRESQL_URI` and `SST_CONFIG_PATH`.

We can define `POSTGRESQL_URI` and `SST_CONFIG_PATH` in the `settings` submodule, such that they're typed and documented.
