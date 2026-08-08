From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:10:05 +0000
Message-ID: <550095.rc3741277754@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741277754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808181005.j9au0vmSW_j5Wks8QDkWoySBSd9aJQJOmroFpLaR1h8@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -48,6 +112,97 @@ in
> [...]
> +        description = ''
> +          ComfyUI custom nodes to symlink into `/var/lib/comfyui/custom_nodes/`.
> +          Each entry is a custom node package (source tree, patches, and Python dependency declarations);
> +          the module injects the package's `passthru.comfyui.pythonDeps` into ComfyUI's Python environment
> +          at build time and symlinks the package into `custom_nodes/<name>` at service start.
> +
> +          Directories placed manually under `/var/lib/comfyui/custom_nodes/` are
> +          left untouched (non-declarative coexistence).

```suggestion
          ComfyUI custom nodes to symlink into `/var/lib/comfyui/custom_nodes/`.
          Each entry is a custom node package the module injects the package's `passthru.comfyui.pythonDeps` into ComfyUI's Python environment
          at build time and symlinks the package into `/var/lib/comfyui/custom_nodes/<name>` at service start.
```
