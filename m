From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Thu, 31 Jul 2025 00:52:53 +0000
Message-ID: <429715.rc2244124717@nixpkgs.nixlore.dev>
In-Reply-To: <429715.patch.701515705416@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev> <429715.patch.701515705416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#discussion_r2244124717
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsfg-vk/package.nix b/pkgs/by-name/ls/lsfg-vk/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Vulkan layer for frame generation (Requires owning Lossless Scaling)";
> +    homepage = "https://github.com/PancakeTAS/lsfg-vk/";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Vulkan layer for frame generation (Requires owning Lossless Scaling)";
    homepage = "https://github.com/PancakeTAS/lsfg-vk/";
    changelog = "https://github.com/PancakeTAS/lsfg-vk/releases/tag/${src.tag}";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
```
