From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:16:04 +0000
Message-ID: <550095.rc3741288709@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741288709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808181604.66NudNujE2ocXF4RiA23eXz6tx4-ry1sQODqrMw3A_Y@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -6,13 +6,77 @@
>  }:
>  let
>    cfg = config.services.comfyui;
> +
> +  # Local package: respect existing user overrides, then layer `extraPackages` on top,
> +  # matching home-assistant's "Respect overrides that already exist" pattern.
> +  # The customNodes `passthru.comfyui.pythonDeps` are merged into the pythonEnvat build time.

```suggestion
```
