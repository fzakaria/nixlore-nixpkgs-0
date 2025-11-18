From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: fix linux-sandbox
Date: Tue, 18 Nov 2025 19:26:22 +0000
Message-ID: <461754.rc2539415643@nixpkgs.nixlore.dev>
In-Reply-To: <461754.patch.f49c090e9995@nixpkgs.nixlore.dev>
References: <461754@nixpkgs.nixlore.dev> <461754.patch.f49c090e9995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461754#discussion_r2539415643
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -254,7 +260,7 @@ stdenv.mkDerivation rec {
>      # on branch/tag information which we don't have with tarball releases.
>      # Note that .bazelversion is always correct and is based on bazel-*
>      # executable name, version checks should work fine
> -    export EMBED_LABEL="${version}- (@non-git)"
> +    export EMBED_LABEL="${version}"

I think this should be a separate PR, in Bazel issue template it's a valid version format
> If bazel info release returns development version or (@non-git), tell us how you built Bazel.

Would also be good to link to any discussions around it in bazel_features repo
