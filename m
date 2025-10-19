From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minc_tools, minc_widgets: CMake 4 compatibility
Date: Sun, 19 Oct 2025 23:49:21 +0000
Message-ID: <453566.rc2443558699@nixpkgs.nixlore.dev>
In-Reply-To: <453566.patch.490b6fc73c12@nixpkgs.nixlore.dev>
References: <453566@nixpkgs.nixlore.dev> <453566.patch.490b6fc73c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453566#discussion_r2443558699
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minc_widgets/package.nix b/pkgs/by-name/mi/minc_widgets/package.nix
> @@ -22,6 +23,14 @@ stdenv.mkDerivation {
>      sha256 = "1b9g6lf37wpp211ikaji4rf74rl9xcmrlyqcw1zq3z12ji9y33bm";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "cmake-fix";

```suggestion
      name = "cmake4-fix.patch";
```
