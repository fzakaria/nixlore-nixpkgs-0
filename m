From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Tue, 25 Nov 2025 11:35:54 +0000
Message-ID: <459416.rc2559662841@nixpkgs.nixlore.dev>
In-Reply-To: <459416.rc2557871337@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev> <459416.rc2557871337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#discussion_r2559662841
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

Ah, was this replaced with the buildRedist's hook?
