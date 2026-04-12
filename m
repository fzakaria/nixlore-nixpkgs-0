From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/torrserver: init module
Date: Sun, 12 Apr 2026 21:39:48 +0000
Message-ID: <496739.rc3070209199@nixpkgs.nixlore.dev>
In-Reply-To: <496739.patch.21e771a73b77@nixpkgs.nixlore.dev>
References: <496739@nixpkgs.nixlore.dev> <496739.patch.21e771a73b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496739#discussion_r3070209199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/torrserver.nix b/nixos/tests/torrserver.nix
> @@ -0,0 +1,18 @@
> [...]
> +        enable = true;
> +        port = 1441;
> +      };
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("torrserver.service")
> +    machine.wait_for_open_port(1441)

Can we check if it is healthy?
