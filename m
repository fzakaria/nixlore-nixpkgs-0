From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magento-cache-clean: init at 1.1.6
Date: Fri, 20 Nov 2026 20:56:01 +0000
Message-ID: <590875.rc4647610599@nixpkgs.nixlore.dev>
In-Reply-To: <590875.patch.03b72b9def08@nixpkgs.nixlore.dev>
References: <590875@nixpkgs.nixlore.dev> <590875.patch.03b72b9def08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590875#discussion_r4647610599
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magento-cache-clean/package.nix b/pkgs/by-name/ma/magento-cache-clean/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-J1Tg6PyW/IdXv9B2YoAH1z93TJyaWpsMvca9+n8p6AQ=";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ];
```
