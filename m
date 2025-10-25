From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Sat, 25 Oct 2025 23:48:15 +0000
Message-ID: <437723.rc2463129402@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.f71cd02b7585@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.f71cd02b7585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2463129402
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.sh b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.sh
> @@ -0,0 +1,130 @@
> +#!/usr/bin/env bash
> +
> +# Requires nix and jq

```suggestion
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p nix jq
```
