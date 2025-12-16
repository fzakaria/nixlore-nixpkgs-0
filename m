From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmeters: init at 0-unstable-2025-12-15
Date: Tue, 16 Dec 2025 00:41:26 +0000
Message-ID: <465089.rc2621296896@nixpkgs.nixlore.dev>
In-Reply-To: <465089.patch.d9ed9e336ee5@nixpkgs.nixlore.dev>
References: <465089@nixpkgs.nixlore.dev> <465089.patch.d9ed9e336ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465089#discussion_r2621296896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +          xorg.libXi
> +          xorg.libXrandr
> +        ]
> +      }
> +  '';
> +
> +  meta = {
> +    description = "Fast and simple audio metering/visualization program for Linux.";

```suggestion
    description = "Fast and simple audio metering/visualization program for Linux";
```
see contributing guide
