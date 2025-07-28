From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] analyze-build, intercept-build, scan-build: init at 19.1.7
Date: Mon, 28 Jul 2025 15:12:49 +0000
Message-ID: <425936.rc2236897528@nixpkgs.nixlore.dev>
In-Reply-To: <425936.patch.15e4bf1a47f5@nixpkgs.nixlore.dev>
References: <425936@nixpkgs.nixlore.dev> <425936.patch.15e4bf1a47f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425936#discussion_r2236897528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libscanbuild/default.nix b/pkgs/development/python-modules/libscanbuild/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp -r "$src/"* "$LIBPATH"
> +  '';
> +
> +  pythonImportsCheck = [ "libscanbuild" ];
> +
> +  meta = {
> +    description = "captures all child process creation and log information about it";
> +    homepage = "https://github.com/llvm/llvm-project/tree/llvmorg-${version}/clang/tools/scan-build-py/lib";

```suggestion
    homepage = "https://github.com/llvm/llvm-project/tree/llvmorg-${version}/clang/tools/scan-build-py/lib/libscanbuild";
```
