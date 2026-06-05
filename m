From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-elasticsearch-exporter: init
Date: Fri, 05 Jun 2026 23:34:33 +0000
Message-ID: <525622.rc3365913967@nixpkgs.nixlore.dev>
In-Reply-To: <525622.rc3365861701@nixpkgs.nixlore.dev>
References: <525622@nixpkgs.nixlore.dev> <525622.rc3365861701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525622#discussion_r3365913967
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/elasticsearch.nix b/nixos/modules/services/monitoring/prometheus/exporters/elasticsearch.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ;
> +
> +  inherit (utils) escapeSystemdExecArgs;
> +
> +  cfg = config.services.prometheus.exporters.elasticsearch;
> +in
> +{
> +  port = 9114;

it [already is](https://github.com/KiaraGrouwstra/nixpkgs/blob/7195e583ce61da209431d542eeac577ea40ec43e/nixos/modules/services/monitoring/prometheus/exporters.nix#L198) - hence the `cfg.port` down a bit. the one over here is just plugged in as default port.
