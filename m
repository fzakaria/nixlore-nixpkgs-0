From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Mon, 04 May 2026 15:01:16 +0000
Message-ID: <515904.rc3182474088@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3181814201@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3181814201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3182474088
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,306 @@
> [...]
> +        );
> +
> +        VirtualAddrNetworkIPv4 = cfg.virtualAddrNetworkIPv4;
> +      };
> +
> +    };
> +
> +    # Open ports on firewall.

Addressed.
