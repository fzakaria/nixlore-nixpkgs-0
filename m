From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rpp-opencl: drop as OpenCL variant is broken and unmaintained
Date: Mon, 09 Mar 2026 11:23:49 +0000
Message-ID: <498102.rc2904811589@nixpkgs.nixlore.dev>
In-Reply-To: <498102.patch.f3ed5bfda58b@nixpkgs.nixlore.dev>
References: <498102@nixpkgs.nixlore.dev> <498102.patch.f3ed5bfda58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498102#discussion_r2904811589
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rpp/default.nix b/pkgs/development/rocm-modules/rpp/default.nix
> @@ -12,22 +12,12 @@
>    boost,
>    python3Packages,
>    buildDocs ? false, # Needs internet
> -  useOpenCL ? false,
>    useCPU ? false,
>    gpuTargets ? clr.localGpuTargets or [ ],

gpuTargets is now unused, is this expected?
