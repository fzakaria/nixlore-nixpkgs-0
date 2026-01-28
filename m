From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Wed, 28 Jan 2026 06:31:14 +0000
Message-ID: <478011.rc2735058656@nixpkgs.nixlore.dev>
In-Reply-To: <478011.rc2676406554@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.rc2676406554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2735058656
X-GitHub-Login: kurogeek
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

Done
