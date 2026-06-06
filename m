From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tilelang: init at 0.1.10
Date: Sat, 06 Jun 2026 10:06:02 +0000
Message-ID: <528303.rc3367116143@nixpkgs.nixlore.dev>
In-Reply-To: <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev> <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303#discussion_r3367116143
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  matplotlib,
> +
> +  # nativeCheckInputs
> +  pytestCheckHook,
> +  einops,
> +  flash-linear-attention,
> +
> +  cudaSupport ? config.cudaSupport,

```suggestion
  cudaSupport ? torch.cudaSupport,
```
In this case, we use `torch` as the reference, both for `stdenv` and `cudaSupport`.
