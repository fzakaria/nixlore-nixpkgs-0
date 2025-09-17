From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensordict: 0.9.1 -> 0.10.0
Date: Wed, 17 Sep 2025 22:05:37 +0000
Message-ID: <441191.rc2356887583@nixpkgs.nixlore.dev>
In-Reply-To: <441191.patch.dfbce9a4d45d@nixpkgs.nixlore.dev>
References: <441191@nixpkgs.nixlore.dev> <441191.patch.dfbce9a4d45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441191#discussion_r2356887583
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -64,33 +73,46 @@
> [...]
>      packaging
>      tensordict
> +    pyvers
>      torch
>    ];
>  
>    optional-dependencies = {
>      atari = gymnasium.optional-dependencies.atari;

```suggestion
    atari = [ gymnasium ] ++ gymnasium.optional-dependencies.atari;
```
