From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Wed, 21 Oct 2026 10:19:07 +0000
Message-ID: <507097.rc4335632990@nixpkgs.nixlore.dev>
In-Reply-To: <507097.rc4318833906@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev> <507097.rc4318833906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#discussion_r4335632990
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
> @@ -0,0 +1,182 @@
> [...]
> +  ++ (lib.optionals (cfg.web.maxRequests != null) [
> +    "--web.max-requests"
> +    (toString cfg.web.maxRequests)
> +  ])
> +  ++ (lib.optionals (cfg.web.telemetryPath != null) [
> +    "--web.telemetry-path"
> +    cfg.web.telemetryPath
> +  ])

applied
