From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Wed, 22 Oct 2025 20:39:16 +0000
Message-ID: <454600.rc2453299888@nixpkgs.nixlore.dev>
In-Reply-To: <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev> <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#discussion_r2453299888
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nylon-wg.nix b/nixos/modules/services/networking/nylon-wg.nix
> @@ -0,0 +1,91 @@
> [...]
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe pkgs.nylon-wg} run -c ${cfg.centralConfig} -n ${cfg.nodeConfig}";
> +        Restart = "always";
> +        RestartSec = "10s";
> +      };
> +

```suggestion
```
