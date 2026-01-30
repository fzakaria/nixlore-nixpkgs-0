From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.miopen: strip dependency on prebuilt kernels for hardware that's not requested
Date: Fri, 30 Jan 2026 18:06:38 +0000
Message-ID: <484006.rc2747402044@nixpkgs.nixlore.dev>
In-Reply-To: <484006.patch.729fc9ab9805@nixpkgs.nixlore.dev>
References: <484006@nixpkgs.nixlore.dev> <484006.patch.729fc9ab9805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484006#discussion_r2747402044
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/miopen/default.nix b/pkgs/development/rocm-modules/miopen/default.nix
> @@ -35,7 +35,8 @@
>    roctracer,
>    python3Packages,
>    gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
> -  buildDocs ? false, # Needs internet because of rocm-docs-core
> +  buildDocs ? false,
> +  # Needs internet because of rocm-docs-core

probably an accidental change from running the wrong formatter?
