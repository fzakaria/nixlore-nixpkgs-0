From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sam2: init at 1.1.0
Date: Wed, 10 Dec 2025 23:46:55 +0000
Message-ID: <469168.rc2608593248@nixpkgs.nixlore.dev>
In-Reply-To: <469168.patch.d713406eb7de@nixpkgs.nixlore.dev>
References: <469168@nixpkgs.nixlore.dev> <469168.patch.d713406eb7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469168#discussion_r2608593248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sam2/default.nix b/pkgs/development/python-modules/sam2/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    torch
> +    torchvision
> +    tqdm
> +  ];
> +
> +  meta = {
> +    description = "SAM 2: Segment Anything in Images and Videos";
> +    homepage = "http://pypi.org/project/sam2";

```suggestion
    homepage = "https://github.com/facebookresearch/sam2";
```
the readme on pypi is mostly broken
