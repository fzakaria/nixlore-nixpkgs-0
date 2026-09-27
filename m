From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse-sqlalchemy: init at 0.3.2-unstable-2025-11-24
Date: Sun, 27 Sep 2026 15:04:56 +0000
Message-ID: <560830.rc4115824996@nixpkgs.nixlore.dev>
In-Reply-To: <560830.patch.6c57888f2caa@nixpkgs.nixlore.dev>
References: <560830@nixpkgs.nixlore.dev> <560830.patch.6c57888f2caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560830#discussion_r4115824996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clickhouse-sqlalchemy.nix b/nixos/tests/clickhouse-sqlalchemy.nix
> @@ -0,0 +1,46 @@
> [...]
> +    patches = pkgs.python3Packages.clickhouse-sqlalchemy.patches or [ ];
> +  };
> +in
> +{
> +  name = "clickhouse-sqlalchemy";
> +  meta.maintainers = [ lib.maintainers.joaosreis ];
> +
> +  nodes.machine =

```suggestion
  containers.machine =
```
