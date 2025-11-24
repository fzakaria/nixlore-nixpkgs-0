From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 24 Nov 2025 22:11:11 +0000
Message-ID: <459416.rc2557871337@nixpkgs.nixlore.dev>
In-Reply-To: <459416.patch.9d38d180dba1@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.patch.9d38d180dba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2557871337
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
> @@ -151,7 +150,7 @@ let
>            cudaNamePrefix
>            manifests
>            markForCudatoolkitRootHook
> -          setupCudaHook
> +          removeStubsFromRunpathHook

what's with the deletion?
