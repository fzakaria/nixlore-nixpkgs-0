From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-gemm: init at 2.1.1.post3
Date: Fri, 10 Apr 2026 22:57:22 +0000
Message-ID: <508313.rc3067072360@nixpkgs.nixlore.dev>
In-Reply-To: <508313.rc3066559837@nixpkgs.nixlore.dev>
References: <508313@nixpkgs.nixlore.dev> <508313.rc3066559837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508313#discussion_r3067072360
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deep-gemm/inject-system-deps.patch b/pkgs/development/python-modules/deep-gemm/inject-system-deps.patch
> @@ -0,0 +1,45 @@
> [...]
> ++    '@cutlass@/include',
> ++    '@fmt@/include',
> + ]
> + build_libraries = ['cuda', 'cudart', 'nvrtc']
> + build_library_dirs = [
> +     f'{CUDA_HOME}/lib64',
> +     f'{CUDA_HOME}/lib64/stubs'
> + ]

Thanks for the comment. I was able to make the patch much leaner.
Please tell me what you think.
