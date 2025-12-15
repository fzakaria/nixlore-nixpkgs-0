From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/reaction: init
Date: Mon, 15 Dec 2025 08:31:16 +0000
Message-ID: <468019.rc2618459315@nixpkgs.nixlore.dev>
In-Reply-To: <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev> <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019#discussion_r2618459315
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -0,0 +1,195 @@
> [...]
> +          CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
> +        };
> +      };
> +
> +      environment.systemPackages = [ cfg.package ];
> +    };
> +
> +  meta.maintainers = with lib.maintainers; [

Add ngi team as maintainer as well.
