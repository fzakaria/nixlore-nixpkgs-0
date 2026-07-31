From: "lanice" <lanice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookorbit: init at 2.8.1, nixos/bookorbit: init module
Date: Fri, 31 Jul 2026 19:02:42 +0000
Message-ID: <531375.rc3692750938@nixpkgs.nixlore.dev>
In-Reply-To: <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
References: <531375@nixpkgs.nixlore.dev> <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531375#discussion_r3692750938
X-GitHub-Login: lanice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookorbit.nix b/nixos/modules/services/web-apps/bookorbit.nix
> @@ -0,0 +1,249 @@
> [...]
> +      default = false;
> +      description = "Open the appropriate ports in the firewall for BookOrbit.";
> +    };
> +
> +    bookPath = mkOption {
> +      type = types.path;
> +      description = "Path where books are stored.";
> +    };

Can this be made optional? It's only effect right now is the tmpfiles rule. On my server I already have a different file structure and permissions/ownership system in place, so this would just be in the way.

And thanks for this PR! I have copied it into my config (adjusted without the bookPath) for the time being while the PR is unmerged, and it works well!
