From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Fri, 09 Jan 2026 14:32:12 +0000
Message-ID: <478011.rc2676406554@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.1d300413e84d@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.1d300413e84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2676406554
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/inventree.nix b/nixos/tests/inventree.nix
> @@ -0,0 +1,23 @@
> [...]
> +        services.inventree = {
> +          enable = true;
> +        };
> +      };
> +  };
> +  testScript = ''
> +    server.wait_for_unit("inventree.service")
> +    server.wait_for_open_port(8000)

maybe use the nginx endpoint instead
