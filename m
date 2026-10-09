From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.influxdb: init at 13.1.7
Date: Fri, 09 Oct 2026 20:00:44 +0000
Message-ID: <572149.rc4234072875@nixpkgs.nixlore.dev>
In-Reply-To: <572149.rc4233778961@nixpkgs.nixlore.dev>
References: <572149@nixpkgs.nixlore.dev> <572149.rc4233778961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572149#discussion_r4234072875
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-influxdb-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-influxdb-datasource/default.nix
> @@ -0,0 +1,13 @@
> +{ grafanaPlugin, lib }:
> +
> +grafanaPlugin {
> +  pname = "grafana-influxdb-datasource";

That's what happen when you rename things in the very last minute. Thanks, fixed !
