From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Fri, 06 Nov 2026 03:53:19 +0000
Message-ID: <576696.rc4488849242@nixpkgs.nixlore.dev>
In-Reply-To: <576696.patch.227466fc6331@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev> <576696.patch.227466fc6331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#discussion_r4488849242
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
> @@ -89,7 +89,7 @@ let
>  
>    src = fetchzip {
>      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
> -    hash = "sha256-sL6fIV2K/00nx1+SrQTWnsPqfg6amHx4053UZNwgg0o=";
> +    hash = "sha256-U6HMAhrFFbZnq4vyEUtQGE+/xJLNNf9FhLQGF6ZMdBM=";

This hash is not matching for me
```suggestion
    hash = "sha256-LfryPPv6H5uDKS7sAy0zh4wZu+u+3FkXoJdyqdOGDwQ=";
```
