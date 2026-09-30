From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix{60,70,74}.plugins.{ember-plus,mongodb,mssql,postgresql}: Init
Date: Wed, 30 Sep 2026 22:22:19 +0000
Message-ID: <567440.rc4149902160@nixpkgs.nixlore.dev>
In-Reply-To: <567440.patch.61f0df8834f4@nixpkgs.nixlore.dev>
References: <567440@nixpkgs.nixlore.dev> <567440.patch.61f0df8834f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567440#discussion_r4149902160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7519,6 +7519,18 @@ with pkgs;
> [...]
> +    plugins = {
> +      ember-plus =
> +        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix { }).${version};
> +      mongodb =
> +        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/mongodb.nix { }).${version};
> +      mssql = (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/mssql.nix { }).${version};
> +      nvidia-gpu =
> +        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/nvidia-gpu.nix { }).${version};

That file seems to be missing from the repo.
