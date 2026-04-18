From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Switch Prometheus to RFC42
Date: Sat, 18 Apr 2026 14:17:07 +0000
Message-ID: <471743.rc3105301267@nixpkgs.nixlore.dev>
In-Reply-To: <471743.patch.a54eaa129136@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev> <471743.patch.a54eaa129136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743#discussion_r3105301267
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -1806,79 +239,101 @@ in
> [...]
> +                  '';
> +
> +                  static_configs = mkOption {
> +                    description = ''
> +                      A list of targets and a common label set for them.
> +                      It is the canonical way to specify static targets in a scrape configuration.
> +
> +                      See the [Prometheus `<static_config>` documentation](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#static_config) a list of targets and a common label set for them. It is the canonical way to specify static targets in a scrape configuration.)

Stray `)` and duplicate line with the text above.
