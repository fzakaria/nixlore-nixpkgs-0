From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Fri, 15 Aug 2025 16:47:59 +0000
Message-ID: <427944.rc2279471892@nixpkgs.nixlore.dev>
In-Reply-To: <427944.rc2278217282@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.rc2278217282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2279471892
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -52,10 +52,53 @@ let
> [...]
> +      "gfx906"
> +      "gfx908"
> +      "gfx90a"
> +    ];
> +    "gfx9-4-generic" = [
> +      "gfx942" # 7.x "gfx950"
> +    ];
> +    "gfx10-1-generic" = [

These match the LLVM target names: https://github.com/llvm/llvm-project/blob/2c20a9bfb3ce7a22b040b4a2694f19beeb616cd0/clang/lib/Basic/OffloadArch.cpp#L56-L94
