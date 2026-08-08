From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:10:35 +0000
Message-ID: <550095.rc3741278674@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741278674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808181035.Rgq3t6-vB2aAbmgHpNT_55mhpKQZtzaMiGEUPy8eR4E@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -48,6 +112,97 @@ in
> [...]
> +                '';
> +              };
> +              url = lib.mkOption {
> +                type = lib.types.str;
> +                description = ''
> +                  The download URL of the model file. Prefer a pinned-resolve URL
> +                  (e.g. HuggingFace's `/resolve/<commit>/<file>`) so the hash stays
> +                  stable.

```suggestion
                  The download URL of the model file.
                  Prefer a pinned-resolve URL (e.g. HuggingFace's `/resolve/<commit>/<file>`) so the hash stays stable.
```
