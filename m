From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add declarative model management
Date: Sun, 27 Sep 2026 12:44:32 +0000
Message-ID: <559742.rc4115375590@nixpkgs.nixlore.dev>
In-Reply-To: <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
References: <559742@nixpkgs.nixlore.dev> <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559742#discussion_r4115375590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -67,6 +80,71 @@ in
> [...]
> +            url = "https://github.com/xinntao/Real-ESRGAN/releases/download/v0.2.2.4/RealESRGAN_x4plus_anime_6B.pth";
> +            hash = "sha256-+HLYN9PJDtLgUie+1xGvVnGm/RyffX6RyRGmHxVemdo=";
> +            installPaths = [ "upscale_models" ];
> +          } ]
> +        '';
> +        description = ''
> +          ComfyUI models to fetch and symlink into `<dataDir>/models/<installPath>/<name>`,
> +          where `<dataDir>` is the directory set by `services.comfyui.dataDir`.

```suggestion
          ComfyUI models to fetch and symlink into `\${services.comfyui.dataDir}/models/<installPath>/<name>`.
```
