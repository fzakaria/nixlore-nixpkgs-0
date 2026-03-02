From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-adguard-exporter: init at 1.2.1
Date: Mon, 02 Mar 2026 10:56:30 +0000
Message-ID: <489129.rc2871773567@nixpkgs.nixlore.dev>
In-Reply-To: <489129.patch.7e94f6e1e699@nixpkgs.nixlore.dev>
References: <489129@nixpkgs.nixlore.dev> <489129.patch.7e94f6e1e699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489129#discussion_r2871773567
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/adguard.nix b/nixos/modules/services/monitoring/prometheus/exporters/adguard.nix
> @@ -0,0 +1,69 @@
> [...]
> +    }
> +  ];
> +
> +  port = 9618;
> +  extraOpts = {
> +    servers = mkOption {
> +      type = types.str;
> +      default = "http://127.0.0.1";

```suggestion
      type = types.listOf types.str;
      default = [ "http://127.0.0.1" ];
```
