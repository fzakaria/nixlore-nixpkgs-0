From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] low_latency_layer: init at 0.2.0
Date: Thu, 06 Aug 2026 19:11:14 +0000
Message-ID: <523475.rc3731338279@nixpkgs.nixlore.dev>
In-Reply-To: <523475.patch.b9ae31ea0e14@nixpkgs.nixlore.dev>
References: <523475@nixpkgs.nixlore.dev> <523475.patch.b9ae31ea0e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523475#discussion_r3731338279
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/low_latency_layer/package.nix b/pkgs/by-name/lo/low_latency_layer/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    vulkan-utility-libraries
> +  ];
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "A Vulkan layer that reduces latency by implementing both AMD and NVIDIA's latency reduction technologies.";

```suggestion
    description = "Vulkan layer for hardware agnostic input latency reduction";
```
