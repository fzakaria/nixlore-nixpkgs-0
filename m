From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-elasticsearch-exporter: init
Date: Fri, 05 Jun 2026 23:13:17 +0000
Message-ID: <525622.rc3365861701@nixpkgs.nixlore.dev>
In-Reply-To: <525622.patch.7195e583ce61@nixpkgs.nixlore.dev>
References: <525622@nixpkgs.nixlore.dev> <525622.patch.7195e583ce61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525622#discussion_r3365861701
X-GitHub-Login: eveeifyeve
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

Is there any reason why we can't configure the port?
