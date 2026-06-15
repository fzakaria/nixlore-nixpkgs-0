From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mail-tlsa-check-exporter: init at 0-unstable-2025-06-12, nixos/prometheus-exporters/mail-tlsa-check: init
Date: Mon, 15 Jun 2026 21:13:36 +0000
Message-ID: <527698.rc3416603720@nixpkgs.nixlore.dev>
In-Reply-To: <527698.rc3376749584@nixpkgs.nixlore.dev>
References: <527698@nixpkgs.nixlore.dev> <527698.rc3376749584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527698#discussion_r3416603720
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mail-tlsa-check.nix b/nixos/modules/services/monitoring/prometheus/exporters/mail-tlsa-check.nix
> @@ -0,0 +1,151 @@
> [...]
> +              example = "imap.example.org";
> +            };
> +            port = mkOption {
> +              description = "The IMAP port to monitor";
> +              type = types.port;
> +              default = 143;
> +              example = 1143;
> +            };

This issue did not exist before, but I agree it is good to document this. I'll watch it as well :)
