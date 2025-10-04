From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: add tunnel type options
Date: Sat, 04 Oct 2025 14:23:12 +0000
Message-ID: <440542.rc2403994476@nixpkgs.nixlore.dev>
In-Reply-To: <440542.patch.714d15406e12@nixpkgs.nixlore.dev>
References: <440542@nixpkgs.nixlore.dev> <440542.patch.714d15406e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440542#discussion_r2403994476
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -690,6 +690,14 @@ in
> [...]
>                  };
> +                type = mkOption {
> +                  type = types.enum [
> +                    "client"
> +                    "udpclient"
> +                  ];
> +                  default = "client";
> +                  description = "Tunnel type for inbound tunnels.";

```suggestion
                  description = "Tunnel type for outbound tunnels.";
```
