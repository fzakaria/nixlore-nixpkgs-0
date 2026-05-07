From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Thu, 07 May 2026 23:28:36 +0000
Message-ID: <516038.rc3205251211@nixpkgs.nixlore.dev>
In-Reply-To: <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r3205251211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom/package.nix b/pkgs/by-name/re/retrom/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 3;
> +    hash = "sha256-MmWCpe7NzzT8W/Ic9y1VzGAp4rk0vxoOxbz5sRRlQs0=";
> +  };
> +
> +  # Cargo.lock has git dependencies

```suggestion
```
