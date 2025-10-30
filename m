From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: init module
Date: Thu, 30 Oct 2025 23:20:42 +0000
Message-ID: <453406.rc2479765508@nixpkgs.nixlore.dev>
In-Reply-To: <453406.patch.c58c765fa58e@nixpkgs.nixlore.dev>
References: <453406@nixpkgs.nixlore.dev> <453406.patch.c58c765fa58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453406#discussion_r2479765508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -0,0 +1,343 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = config.virtualisation.docker.enable;
> +        message = "Komodo Periphery requires Docker. Set virtualisation.docker.enable = true;";
> +      }
> +    ];
> +

```suggestion
```
