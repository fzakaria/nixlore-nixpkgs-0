From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Wed, 12 Aug 2026 12:03:19 +0000
Message-ID: <550046.rc3766208433@nixpkgs.nixlore.dev>
In-Reply-To: <550046@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3766208433
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openproject.nix b/nixos/tests/openproject.nix
> @@ -0,0 +1,117 @@
> [...]
> +        networking.hosts."127.0.0.1" = [
> +          "site1.local"
> +          "site2.local"
> +        ];
> +      };
> +
> +    invoiceplane_nginx =
> +      { ... }:

Same pattern as https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3756618397
```suggestion
      
```
