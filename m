From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 22 Jan 2026 19:05:51 +0000
Message-ID: <460730.rc2718218981@nixpkgs.nixlore.dev>
In-Reply-To: <460730.rc2716749216@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev> <460730.rc2716749216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#discussion_r2718218981
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -19,6 +19,29 @@ in
>      openFirewall = (lib.mkEnableOption "") // {
>        description = "Whether to open the firewall port (default 45876).";
>      };
> +    smartmon = {
> +      enable = lib.mkOption {
> +        default = true;
> +        example = false;

My bad, I was already outdated.
Since 0.18.0, it is written: 
```
- Collect S.M.A.R.T. data in the background every hour.
- Add SMART_INTERVAL environment variable to customize S.M.A.R.T. data collection interval.
```
