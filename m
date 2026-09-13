From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Sun, 13 Sep 2026 11:05:56 +0000
Message-ID: <559588.rc3999441580@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3966788471@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3966788471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3999441580
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/netbird-relay.nix b/nixos/modules/services/networking/netbird/netbird-relay.nix
> @@ -0,0 +1,237 @@
> [...]
> +        };
> +        options.stun-ports = lib.mkOption {
> +          type = types.listOf types.port;
> +          default = [ 3478 ];
> +          description = "STUN server UDP ports";
> +        };
> +        options.log-level = lib.mkOption {
> +          type = types.enum [

I'll submit a different PR fixing those  then
