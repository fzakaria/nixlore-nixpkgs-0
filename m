From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaiiu-immich-proxy: init at 0.1.0 and module
Date: Wed, 04 Feb 2026 00:30:57 +0000
Message-ID: <485983.rc2761630161@nixpkgs.nixlore.dev>
In-Reply-To: <485983.patch.55c36e5e7ddf@nixpkgs.nixlore.dev>
References: <485983@nixpkgs.nixlore.dev> <485983.patch.55c36e5e7ddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485983#discussion_r2761630161
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yaiiu-immich-proxy.nix b/nixos/modules/services/web-apps/yaiiu-immich-proxy.nix
> @@ -0,0 +1,85 @@
> [...]
> +        Group = "yaiiu-immich-proxy";
> +        DynamicUser = true;
> +        Type = "simple";
> +        Restart = "on-failure";
> +        RestartSec = 3;
> +
> +        # Hardening
> +        CapabilityBoundingSet = "";

```suggestion
        CapabilityBoundingSet = [ "" ];
```
