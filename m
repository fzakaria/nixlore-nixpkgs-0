From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] labgrid.coordinator.service: Provide the service
Date: Wed, 04 Mar 2026 00:46:31 +0000
Message-ID: <492469.rc2881219137@nixpkgs.nixlore.dev>
In-Reply-To: <492469.patch.a3d4baad773e@nixpkgs.nixlore.dev>
References: <492469@nixpkgs.nixlore.dev> <492469.patch.a3d4baad773e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492469#discussion_r2881219137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/labgrid/coordinator.nix b/nixos/modules/services/development/labgrid/coordinator.nix
> @@ -0,0 +1,96 @@
> [...]
> +        description = "Bind address for the labgrid coordinator.";
> +      };
> +
> +      debug = lib.mkOption {
> +        default = false;
> +        type = with lib.types; bool;
> +        description = ''
> +          Enable debug mode.

```suggestion
          Whether to enable debug mode.
```
