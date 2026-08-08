From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 17:33:14 +0000
Message-ID: <550095.rc3741211193@nixpkgs.nixlore.dev>
In-Reply-To: <550095.r4889326639@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.r4889326639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741211193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/comfyui/custom-nodes/comfyui-manager/package.nix b/pkgs/servers/comfyui/custom-nodes/comfyui-manager/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pname = "comfyui-manager";
> +  # No tags upstream.
> +  version = "3.41-unstable-2026-08-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "ltdrdata";
> +    repo = "ComfyUI-Manager";
> +    rev = "d47c9346190397e1c316bc5a82155faaf9f5d700";

```suggestion
    tag = version;
```
