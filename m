From: "C0BECTb" <C0BECTb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Sat, 28 Mar 2026 17:12:43 +0000
Message-ID: <504272.rc3005063006@nixpkgs.nixlore.dev>
In-Reply-To: <504272.rc3003918855@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.rc3003918855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3005063006
X-GitHub-Login: C0BECTb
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

Review
