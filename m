From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuvs: init at 26.08.01
Date: Sun, 25 Oct 2026 16:53:32 +0000
Message-ID: <578873.rc4371593250@nixpkgs.nixlore.dev>
In-Reply-To: <578873.patch.78884c6d37a3@nixpkgs.nixlore.dev>
References: <578873@nixpkgs.nixlore.dev> <578873.patch.78884c6d37a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578873#discussion_r4371593250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuvs/package.nix b/pkgs/development/cuda-modules/packages/cuvs/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    cuda_nvcc
> +    rapids-cmake
> +    python3
> +    git

```suggestion
    gitMinimal
```
have you tried?
