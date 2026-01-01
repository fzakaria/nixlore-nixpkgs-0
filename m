From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add support for more auth options
Date: Thu, 01 Jan 2026 18:06:47 +0000
Message-ID: <475735.rc2656526350@nixpkgs.nixlore.dev>
In-Reply-To: <475735.patch.21a5656772f3@nixpkgs.nixlore.dev>
References: <475735@nixpkgs.nixlore.dev> <475735.patch.21a5656772f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475735#discussion_r2656526350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -338,6 +338,21 @@ in
> [...]
> +                  };
> +
> +                  masterUser = lib.mkOption {
> +                    type = with types; nullOr str;
> +                    default = null;
> +                    description = ''
> +                      If the master is password protected via ACLs this option can be used to specify
> +                      the Redis user that is used by replicas.'';

```suggestion
                      the Redis user that is used by replicas.
                    '';
```
