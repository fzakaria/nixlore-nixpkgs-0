From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:13:51 +0000
Message-ID: <550095.rc3741284888@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741284888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808181351.WwxGyuqd7eKvx-AK3XdeG1GC1hwUqoLv4CuOFaOQz8M@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -6,13 +6,77 @@
> [...]
>  {
>    options = {
>      services.comfyui = {
>        enable = lib.mkEnableOption "ComfyUI";
>        package = lib.mkPackageOption pkgs "comfyui" { };
> 
> +      acceleration = lib.mkOption {
> +        type = lib.types.nullOr (

```suggestion
        type =
```
