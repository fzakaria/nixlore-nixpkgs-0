From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 10:31:45 +0000
Message-ID: <559588.rc3967356874@nixpkgs.nixlore.dev>
In-Reply-To: <559588.patch.c3472d08f978@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.patch.c3472d08f978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3967356874
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/netbird-relay.nix b/nixos/modules/services/networking/netbird/netbird-relay.nix
> @@ -0,0 +1,237 @@
> [...]
> +
> +        WARNING: You must manually open listen-address port/tcp and port 80/tcp,
> +        if you are exposing the relay directly to the internet.
> +        Review [set-up-external-relays](https://docs.netbird.io/selfhosted/maintenance/scaling/set-up-external-relays)
> +      '';
> +    };
> +
> +    authSecretFile = lib.mkOption {

Any reason why this is a separate option? It feels off having both this special option as well as a generic `environmentFile`.
