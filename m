From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sun, 16 Nov 2025 16:50:11 +0000
Message-ID: <442904.rc2532076904@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2532076904
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,212 @@
> [...]
> +
> +    boot.kernel.sysctl = {
> +      "net.ipv4.ip_forward" = 1;
> +      "net.ipv6.conf.all.forwarding" = 1;
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ WitteShadovv ];

Would like to be the maintainer of the module as well if I can :3
