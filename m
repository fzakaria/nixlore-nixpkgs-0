From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] rocmPackages: clean up, reduce closure sizes
Date: Sat, 11 Oct 2025 05:25:26 +0000
Message-ID: <444860.rc2422505316@nixpkgs.nixlore.dev>
In-Reply-To: <444860.rc2393914068@nixpkgs.nixlore.dev>
References: <444860@nixpkgs.nixlore.dev> <444860.rc2393914068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444860#discussion_r2422505316
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -384,121 +400,93 @@ rec {
> [...]
>        inherit lld llvm;
>      };
>    };
>  
> -  clang = rocmcxx;
> -
> -  # Emulate a monolithic ROCm LLVM build to support building ROCm's in-tree LLVM projects
> -  # TODO(@LunNova): destroy this

Love this!
