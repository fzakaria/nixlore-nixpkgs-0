From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuvs: init at 26.08.01
Date: Tue, 27 Oct 2026 04:41:06 +0000
Message-ID: <578873.rc4385139884@nixpkgs.nixlore.dev>
In-Reply-To: <578873.rc4371593250@nixpkgs.nixlore.dev>
References: <578873@nixpkgs.nixlore.dev> <578873.rc4371593250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578873#discussion_r4385139884
X-GitHub-Login: ethancedwards8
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

works!
