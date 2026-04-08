From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mlx-lm: 0.31.1 -> 0.31.2; python3Packages.mlx-vlm: 0.4.2 -> 0.4.4
Date: Wed, 08 Apr 2026 23:14:38 +0000
Message-ID: <507750.rc3054660033@nixpkgs.nixlore.dev>
In-Reply-To: <507750.patch.5795e6d577cc@nixpkgs.nixlore.dev>
References: <507750@nixpkgs.nixlore.dev> <507750.patch.5795e6d577cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507750#discussion_r3054660033
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-vlm/default.nix b/pkgs/development/python-modules/mlx-vlm/default.nix
> @@ -63,6 +64,7 @@ buildPythonPackage (finalAttrs: {
>      psutil
>      pytestCheckHook
>      rich
> +    sentencepiece

Yet another undeclared dependency... Can uv someday implement a dependency checker/scanner?
