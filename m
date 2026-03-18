From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Wed, 18 Mar 2026 11:37:41 +0000
Message-ID: <470416.rc2952790767@nixpkgs.nixlore.dev>
In-Reply-To: <470416.patch.c70e3c440239@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.patch.c70e3c440239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2952790767
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/goupile.nix b/nixos/modules/services/web-apps/goupile.nix
> @@ -0,0 +1,172 @@
> [...]
> +          wants = [ "network-online.target" ];
> +          after = [ "network-online.target" ];
> +          wantedBy = [ "multi-user.target" ];
> +
> +          unitConfig = {
> +            Documentation = "https://goupile.org/en";
> +            Description = "Goupile eCRF";
> +          };

```suggestion
          documentation = "https://goupile.org/en";
          description = "Goupile eCRF";
```
