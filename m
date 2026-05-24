From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sun, 24 May 2026 19:51:39 +0000
Message-ID: <509610.rc3295215482@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3295215482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,198 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    services.autokuma = {
> +      localUptimeKuma = lib.mkDefault config.services.uptime-kuma.enable;
> +      settings = {
> +        # set for systemd LogsDirectory to work
> +        log_dir = "/var/log/autokuma";
> +        # set for systemd StateDirectory to work

```suggestion
        log_dir = "/var/log/autokuma";
```
