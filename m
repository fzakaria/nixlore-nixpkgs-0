From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pointcloud: init at 1.2.5
Date: Thu, 23 Oct 2025 17:19:36 +0000
Message-ID: <454969.rc2456224000@nixpkgs.nixlore.dev>
In-Reply-To: <454969@nixpkgs.nixlore.dev>
References: <454969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454969#discussion_r2456224000
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pointcloud.nix b/pkgs/servers/sql/postgresql/ext/pointcloud.nix
> @@ -0,0 +1,165 @@
> [...]
> +          description = "Casting a pcpoint to a postgis geometry works";
> +        }
> +      ];
> +    };
> +  };
> +
> +  meta = {
> +    description = "A PostgreSQL extension for storing point cloud (LIDAR) data.";

The contribution guidelines ask for:


```suggestion
    description = "PostgreSQL extension for storing point cloud (LIDAR) data";
```
