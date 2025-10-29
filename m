From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorch: init at 2.9.0
Date: Wed, 29 Oct 2025 16:43:27 +0000
Message-ID: <456693.rc2474227755@nixpkgs.nixlore.dev>
In-Reply-To: <456693.patch.213364cce46f@nixpkgs.nixlore.dev>
References: <456693@nixpkgs.nixlore.dev> <456693.patch.213364cce46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456693#discussion_r2474227755
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtorch/package.nix b/pkgs/by-name/li/libtorch/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  gbenchmark,
> +  python3,
> +  python3Packages,
> +  protobuf,
> +  fetchFromGitHub,
> +  cudaSupport ? config.cudaSupport,
> +  cudaPackages,
> +  ...

```suggestion
```
ellipses don't belong in package recipes, `callPackage` can figure out arbitrary args
