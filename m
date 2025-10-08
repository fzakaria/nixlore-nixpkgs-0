From: "albertlarsan68" <albertlarsan68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Wed, 08 Oct 2025 16:56:02 +0000
Message-ID: <427723.rc2414485571@nixpkgs.nixlore.dev>
In-Reply-To: <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2414485571
X-GitHub-Login: albertlarsan68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,285 @@
> [...]
> +      after = [
> +        "network.target"
> +        "monero.service"
> +        "system-modules-load.target"
> +      ];
> +      wants = [
> +        "network.target"
> +        "monero.service"

Does this mean that if the host doesn't have a Monero node, then p2pool will not work correctly?
