From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Fri, 12 Sep 2025 23:27:17 +0000
Message-ID: <427944.rc2345598099@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.05ddfcff656c@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.05ddfcff656c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2345598099
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -187,49 +187,52 @@ let
> [...]
> -      rocm-comgr
> -      rocm-device-libs
> -      rocm-runtime
> -      rocm-smi
> -      clr.icd
> -      hipify
> -    ];
> +    paths =

I'd like to avoid this massive reindent
