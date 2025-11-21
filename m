From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Fri, 21 Nov 2025 23:33:24 +0000
Message-ID: <462287.rc2551211943@nixpkgs.nixlore.dev>
In-Reply-To: <462287.patch.911e4c6578a3@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev> <462287.patch.911e4c6578a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#discussion_r2551211943
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,232 @@
> [...]
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Whether to open the port in the firewall.
> +      '';
> +    };

Optional Nit:


```suggestion
    openFirewall = lib.mkEnableOption "firewall rules for LibreChat";
```
