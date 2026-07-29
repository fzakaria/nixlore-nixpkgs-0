From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Wed, 29 Jul 2026 00:33:12 +0000
Message-ID: <491344.rc3670122195@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3670122195
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +      mimeTypes = [ "x-scheme-handler/nxm" ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Open-source mod manager from Nexus Mods";
> +    homepage = "https://github.com/Nexus-Mods/Vortex";
> +    changelog = "https://github.com/Nexus-Mods/Vortex/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Nexus-Mods/Vortex/releases/tag/${finalAttrs.src.tag}";
```
