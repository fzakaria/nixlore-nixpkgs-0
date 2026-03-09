From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rpp-opencl: drop as OpenCL variant is broken and unmaintained
Date: Mon, 09 Mar 2026 11:51:30 +0000
Message-ID: <498102.rc2904951667@nixpkgs.nixlore.dev>
In-Reply-To: <498102.rc2904811589@nixpkgs.nixlore.dev>
References: <498102@nixpkgs.nixlore.dev> <498102.rc2904811589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498102#discussion_r2904951667
X-GitHub-Login: LunNova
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

Nope, fixed.
