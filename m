From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Sat, 28 Mar 2026 01:29:18 +0000
Message-ID: <495256.rc3003893409@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc3002455739@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc3002455739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r3003893409
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,137 @@
> [...]
> +            type = lib.types.bool;
> +            default = false;
> +            description = "Listen to any address";
> +            apply = x: if x then "1" else "0";
> +          };
> +          PORT = lib.mkOption {
> +            type = lib.types.port;
> +            default = 12000;

It's a typo. fixed
