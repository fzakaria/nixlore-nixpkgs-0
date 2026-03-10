From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages.{clr,migraphx,miopen,rocm-comgr}: fix runtime hiprtc failures
Date: Tue, 10 Mar 2026 16:05:17 +0000
Message-ID: <498395.rc2912843106@nixpkgs.nixlore.dev>
In-Reply-To: <498395.patch.c1c21ed52282@nixpkgs.nixlore.dev>
References: <498395@nixpkgs.nixlore.dev> <498395.patch.c1c21ed52282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498395#discussion_r2912843106
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/migraphx/test-migraphx-driver.nix b/pkgs/development/rocm-modules/migraphx/test-migraphx-driver.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [
> +    writableTmpDirAsHomeHook
> +    migraphx
> +    clr
> +    rocm-smi
> +  ];
> +
> +  # FIXME(@LunNova): tol values are set too high - was seeing high divergence on iGPU

declaring this to be a future @LunNova problem!
