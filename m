From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 2.0.4 -> 2.2.2
Date: Sun, 22 Mar 2026 17:57:38 +0000
Message-ID: <498027.rc2971844513@nixpkgs.nixlore.dev>
In-Reply-To: <498027.patch.dc846d08f266@nixpkgs.nixlore.dev>
References: <498027@nixpkgs.nixlore.dev> <498027.patch.dc846d08f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498027#discussion_r2971844513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
> @@ -5,31 +5,32 @@
> [...]
>      repo = "data-importer";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-PeJf0b15865iz6q3vPNIIEg8UggP7OTukyRn3yLI25o=";
> +    hash = "sha256-4O1zRb6xxxSedbgHmm6tigk6UT00IJNN2eEMiCcbxEI=";
>    };
>  
> -  buildInputs = [ php84 ];
> +  buildInputs = [ php' ];

```suggestion
  buildInputs = [ php ];
```
