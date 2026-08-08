From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:10:59 +0000
Message-ID: <550095.rc3741279380@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.ed133d855e6c@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.ed133d855e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741279380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -48,6 +112,97 @@ in
> [...]
> +                  stable.
> +                '';
> +              };
> +              hash = lib.mkOption {
> +                type = lib.types.str;
> +                example = lib.fakeHash;
> +                description = ''
> +                  The SRI hash of the model file. Generate it with `nix-prefetch-url <url>`.

```suggestion
                  The SRI hash of the model file. Generate either with `nix-prefetch-url <url>` or by deploying once with an empty hash.
```
