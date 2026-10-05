From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add an extraPackages option and drop withManager
Date: Mon, 05 Oct 2026 10:44:19 +0000
Message-ID: <570398.rc4183115435@nixpkgs.nixlore.dev>
In-Reply-To: <570398.patch.bb676db519bc@nixpkgs.nixlore.dev>
References: <570398@nixpkgs.nixlore.dev> <570398.patch.bb676db519bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570398#discussion_r4183115435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -80,9 +79,7 @@ let
>        transformers
>        yarl
>      ]
> -    ++ lib.optionals withManager [
> -      ps.comfyui-manager
> -    ];
> +    ++ (extraPackages ps);

```suggestion
    ++ extraPackages ps;
```
those should be optional
