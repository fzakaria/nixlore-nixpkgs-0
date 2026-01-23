From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkanscenegraph: init at 1.1.12
Date: Fri, 23 Jan 2026 21:18:26 +0000
Message-ID: <475105.rc2722877413@nixpkgs.nixlore.dev>
In-Reply-To: <475105.patch.022296264ea6@nixpkgs.nixlore.dev>
References: <475105@nixpkgs.nixlore.dev> <475105.patch.022296264ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475105#discussion_r2722877413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkanscenegraph/package.nix b/pkgs/by-name/vu/vulkanscenegraph/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    libxcb
> +    vulkan-headers
> +    vulkan-loader
> +  ];
> +
> +  meta = {
> +    description = "Vulkan & C++17 based Scene Graph Project";
> +    homepage = "http://www.vulkanscenegraph.org";

```suggestion
    homepage = "https://www.vulkanscenegraph.org";
```
