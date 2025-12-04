From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/headscale: dns split & extra_records options
Date: Thu, 04 Dec 2025 15:17:53 +0000
Message-ID: <467811.rc2589494529@nixpkgs.nixlore.dev>
In-Reply-To: <467811.patch.433cb237279d@nixpkgs.nixlore.dev>
References: <467811@nixpkgs.nixlore.dev> <467811.patch.433cb237279d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467811#discussion_r2589494529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -329,6 +329,49 @@ in
> [...]
> +                      };
> +                    };
> +                  }
> +                );
> +                default = [ ];
> +                description = ''
> +                  Extra DNS records to expose to clients.
> +                '';

```suggestion
                '';
                example = ''
                  [ {
                    name = "grafana.tailnet.example.com";
                    type = "A";
                    example = "100.64.0.3";
                  } ]
                '';
```
