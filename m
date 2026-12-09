From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:39:24 +0000
Message-ID: <550095.rc4861721029@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.8180e6bfedb7@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.8180e6bfedb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861721029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix b/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +buildComfyUICustomNode (finalAttrs: {
> +  pname = "comfyui-crystools";
> +  version = "1.26.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "crystian";
> +    repo = "ComfyUI-Crystools";
> +    tag = "1.26.0";

```suggestion
    tag = finalAttrs.version;
```
