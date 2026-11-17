From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyslurm: 25.11.2-unstable-2026-11-02 -> 26.05.0
Date: Tue, 17 Nov 2026 17:58:49 +0000
Message-ID: <589443.rc4603647028@nixpkgs.nixlore.dev>
In-Reply-To: <589443.patch.cb5eede1aa21@nixpkgs.nixlore.dev>
References: <589443@nixpkgs.nixlore.dev> <589443.patch.cb5eede1aa21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589443#discussion_r4603647028
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
> @@ -7,17 +7,15 @@
> [...]
>    src = fetchFromGitHub {
>      repo = "pyslurm";
>      owner = "PySlurm";
> -    #tag = "v${version}";
> -    # https://github.com/PySlurm/pyslurm/pull/427
> -    rev = "9d9a80365d158021d4dc87cbdc4ead7ecfbbec55";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-zHPO/WqnqUA8iBc+J+uJxf+wzpDKzHf8AEd+9jiXS74=";

```suggestion
    hash = "sha256-0RiQrK+NO85MyF7nCsSMbAnbHFl7Zi+hqNrdGYDyaLw=";
```
Forgot to update the hash :)
