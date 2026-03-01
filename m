From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkmate-capture: init at 1.3.2
Date: Sun, 01 Mar 2026 09:02:33 +0000
Message-ID: <493358.rc2868680399@nixpkgs.nixlore.dev>
In-Reply-To: <493358.patch.9211039f1c89@nixpkgs.nixlore.dev>
References: <493358@nixpkgs.nixlore.dev> <493358.patch.9211039f1c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493358#discussion_r2868680399
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/checkmate-capture.nix b/nixos/modules/services/monitoring/checkmate-capture.nix
> @@ -0,0 +1,113 @@
> [...]
> +        default = "release";
> +        description = ''
> +          The mode of the Gin framework.
> +        '';
> +      };
> +
> +      port = mkOption {
> +        type = types.int;

```suggestion
        type = types.port;
```
