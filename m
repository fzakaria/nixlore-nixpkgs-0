From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Sat, 28 Mar 2026 01:49:29 +0000
Message-ID: <504272.rc3003918855@nixpkgs.nixlore.dev>
In-Reply-To: <504272.patch.8cbf3ebedf70@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.patch.8cbf3ebedf70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3003918855
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/telemt.nix b/nixos/modules/services/networking/telemt.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +        SystemCallFilter = [
> +          "@system-service"
> +        ];
> +
> +        SystemCallArchitectures = "native";
> +      };
> +    };

Open port in the firewall here in case 'settings.server.port' is set
