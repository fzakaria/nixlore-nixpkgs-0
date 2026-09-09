From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 13:20:37 +0000
Message-ID: <559588.rc3968902482@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3967349221@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3967349221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3968902482
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/netbird-relay.nix b/nixos/modules/services/networking/netbird/netbird-relay.nix
> @@ -0,0 +1,237 @@
> [...]
> +    environmentFile = lib.mkOption {
> +      type = types.nullOr types.externalPath;
> +      default = null;
> +      description = ''
> +        Path (as string) to an EnvironmentFile with the netbird relay environment variables.
> +        You can find all the variables under [Relay runtime env variables](https://docs.netbird.io/selfhosted/environment-variables#runtime-variables-2).
> +
> +        WARNING: Not used by openFirewall, nor systemd hardening

This is relevant for the ports an anything else? I think it might be good to state the specific things that will not work, right now it sounds pretty ominous.
