From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Sun, 05 Jul 2026 10:13:58 +0000
Message-ID: <537184.rc3524678725@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3520868707@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3520868707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3524678725
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpp-interop/package.nix b/pkgs/by-name/cp/cpp-interop/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +        "-DCling_DIR=${clingRoot}/lib/cmake/cling"
> +        "-DLLVM_DIR=${clingRoot}/lib/cmake/llvm"
> +        "-DClang_DIR=${clingRoot}/lib/cmake/clang"
> +      ]
> +    else
> +      [
> +        "-DLLVM_DIR=${llvm.dev}/lib/cmake/llvm"
> +        "-DClang_DIR=${clang.dev}/lib/cmake/clang"

I tried removing this and it broke the build.
