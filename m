From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 17:01:05 +0000
Message-ID: <573885.rc4273815425@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4273815425
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/hipblaslt/default.nix b/pkgs/development/rocm-modules/hipblaslt/default.nix
> @@ -113,29 +120,47 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    patches = [
> -    # Upstream issue requesting properly specifying
> -    # parallel-jobs for these invocations
> -    # https://github.com/ROCm/rocm-libraries/issues/1242
> -    ./parallel-buildSourceCodeObjectFile.diff

Why remove this change? The upstream issue remains open.
