From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:35:32 +0000
Message-ID: <550095.rc4861668862@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861668862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209183532.o6O0XtbwUbsN7UnpPGdS1UPxHClY19rELkUlW8XSdgU@z>

> diff --git a/pkgs/by-name/co/comfyui/build-custom-node.nix b/pkgs/by-name/co/comfyui/build-custom-node.nix
> @@ -0,0 +1,59 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +}:
> +
> +# ComfyUI loads custom nodes by adding a directory below `custom_nodes/` to
> +# `sys.path` and importing its `__init__.py`.  Keep the source tree intact at
> +# `$out` instead of installing it into `site-packages`; the NixOS module links
> +# `$out` into the data directory.

```suggestion
# ComfyUI loads custom nodes by adding a directory below `custom_nodes/` to
# `sys.path` and importing its `__init__.py`.
# The NixOS module then links the packages into the data directory
```
