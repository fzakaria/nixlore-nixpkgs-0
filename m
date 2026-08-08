From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 17:29:45 +0000
Message-ID: <550095.rc3741200980@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741200980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -24,6 +24,17 @@
> [...]
> +  as [services.comfyui](#opt-services.comfyui.enable), with declarative
> +  [models](#opt-services.comfyui.models) and
> +  [customNodes](#opt-services.comfyui.customNodes) options for fetching models
> +  and installing custom nodes, plus
> +  [extraPackages](#opt-services.comfyui.extraPackages) for node dependencies.
> +  [acceleration](#opt-services.comfyui.acceleration) for selecting the
> +  hardware acceleration device (`"cpu"` / `"cuda"`, defaulting to following
> +  `nixpkgs.config.cudaSupport`).

```suggestion
- [ComfyUI](https://github.com/Comfy-Org/ComfyUI), a powerful and modular diffusion model GUI, API, and backend with a graph/nodes interface.
  Available as [services.comfyui](#opt-services.comfyui.enable).
```
