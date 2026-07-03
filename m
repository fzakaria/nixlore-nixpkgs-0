From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Fri, 03 Jul 2026 15:39:17 +0000
Message-ID: <537184.rc3520827222@nixpkgs.nixlore.dev>
In-Reply-To: <537184.patch.f245dd649174@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.patch.f245dd649174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3520827222
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +{
> +  cpp11-kernel = mkKernelSpec "c++11";
> +  cpp14-kernel = mkKernelSpec "c++14";
> +  cpp17-kernel = mkKernelSpec "c++17";
> +  cpp20-kernel = mkKernelSpec "c++20";
> +  cpp23-kernel = mkKernelSpec "c++23";
> +

Any interest in adding the c or c/c++ with open kernels? Here is an example of a c kernel spec https://github.com/compiler-research/xeus-cpp/blob/main/share/jupyter/kernels/xc23/kernel.json.in and c with openmp https://github.com/compiler-research/xeus-cpp/blob/main/share/jupyter/kernels/xc23-omp/kernel.json.in
