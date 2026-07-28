From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Tue, 28 Jul 2026 09:45:36 +0000
Message-ID: <521006.rc3664477489@nixpkgs.nixlore.dev>
In-Reply-To: <521006.rc3653609920@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.rc3653609920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3664477489
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netplan.nix b/nixos/modules/services/networking/netplan.nix
> @@ -0,0 +1,69 @@
> [...]
> +          }
> +        '';
> +        description = "Netplan YAML configuration files to write under /etc/netplan/";
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.install {

I agree.
