From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-tlsa-check-exporter: init at 0-unstable-2025-06-12, nixos/prometheus-exporters/mail-tlsa-check: init
Date: Mon, 08 Jun 2026 22:32:29 +0000
Message-ID: <527698.rc3376732475@nixpkgs.nixlore.dev>
In-Reply-To: <527698.patch.cd65877bf57c@nixpkgs.nixlore.dev>
References: <527698@nixpkgs.nixlore.dev> <527698.patch.cd65877bf57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527698#discussion_r3376732475
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mail-tlsa-check.nix b/nixos/modules/services/monitoring/prometheus/exporters/mail-tlsa-check.nix
> @@ -0,0 +1,151 @@
> [...]
> +            default = true;
> +            example = false;
> +          };
> +          server.port = mkOption {
> +            description = ''
> +              The port that the exporter listens on.
> +
> +              This is a read-only option that is read from {option}`services.prometheus.exporters.mail-tlsa-check.port`.

```suggestion
              ::: {.note}
              This is a read-only option that is read from {option}`services.prometheus.exporters.mail-tlsa-check.port`.
              :::
```
