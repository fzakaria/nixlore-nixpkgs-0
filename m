From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:08:12 +0000
Message-ID: <440534.rc2326208631@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326208631
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/common-let.nix b/pkgs/by-name/op/opencl-clang/llvm/common-let.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version ? null,
> +}:
> +
> +{
> +  llvm_meta = {
> +    license = [ lib.licenses.ncsa ];
> +    maintainers = [ lib.maintainers.SuperSandro2000 ];
> +    platforms = lib.platforms.x86;

Presumably only Linux.
