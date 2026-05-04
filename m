From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Mon, 04 May 2026 19:39:48 +0000
Message-ID: <515904.rc3184033406@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3181850427@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3181850427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3184033406
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,306 @@
> [...]
> +
> +            skuid tor return # Do not modify any tor packets
> +
> +            # Do not modify any squid packets
> +            ${lib.optionalString (cfg.client.clearnetProxy.enable)
> +
> +              "skuid squid return"
> +            }

Removed blank line and formatted.
