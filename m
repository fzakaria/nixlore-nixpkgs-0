From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grafana: 13.1.6 -> 13.2.3
Date: Sun, 04 Oct 2026 13:38:29 +0000
Message-ID: <569875.rc4177885016@nixpkgs.nixlore.dev>
In-Reply-To: <569875.patch.00dd543fa910@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev> <569875.patch.00dd543fa910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875#discussion_r4177885016
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
> @@ -25,14 +25,18 @@
>    grafana-pyroscope-app = callPackage ./grafana-pyroscope-app { };
>    grafana-sentry-datasource = callPackage ./grafana-sentry-datasource { };
>    grafana-worldmap-panel = callPackage ./grafana-worldmap-panel { };
> +  jaeger = callPackage ./jaeger { };

Was this a default data source before?
