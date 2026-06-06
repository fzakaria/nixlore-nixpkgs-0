From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tilelang: init at 0.1.10
Date: Sat, 06 Jun 2026 22:28:45 +0000
Message-ID: <528303.rc3368375478@nixpkgs.nixlore.dev>
In-Reply-To: <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev> <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303#discussion_r3368375478
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +  ];
> +  disabledTestPaths = [
> +    "3rdparty"
> +    # ImportError: cannot import name 'AutoModelForVision2Seq' from 'transformers'
> +    "examples/bitnet-1.58b/vllm_workspace"
> +    # FileNotFoundError: [Errno 2] No such file or directory: './old/bin/python'
> +    "maint/scripts/test_perf_regression.py"
> +    # "examples/gemm_streamk/test_example_tilelang_gemm_streamk.py"

```suggestion
```
This is probably a left-over, right?
