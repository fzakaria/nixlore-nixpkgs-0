From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: wrap binary so NVCC can always find compiler
Date: Wed, 26 Nov 2025 20:49:43 +0000
Message-ID: <465329.rc2566456072@nixpkgs.nixlore.dev>
In-Reply-To: <465329.patch.2fe0be4dab26@nixpkgs.nixlore.dev>
References: <465329@nixpkgs.nixlore.dev> <465329.patch.2fe0be4dab26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465329#discussion_r2566456072
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh b/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
> @@ -92,8 +92,6 @@ setupCUDAToolkitCompilers() {
>      export CUDAHOSTCXX="@ccFullPath@"

Probably want to break up the hook's dependency on the cc too 🤔 Because now we have 3 references all from different places
