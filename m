From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blis: 1.3.0 -> 1.3.3
Date: Thu, 01 Jan 2026 12:01:47 +0000
Message-ID: <475834.rc2656310077@nixpkgs.nixlore.dev>
In-Reply-To: <475834.patch.1fdbaec0bbb3@nixpkgs.nixlore.dev>
References: <475834@nixpkgs.nixlore.dev> <475834.patch.1fdbaec0bbb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475834#discussion_r2656310077
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -21,16 +22,23 @@
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/explosion/cython-blis/commit/1498af063ea924e2e2334a3f5ab49ae1a66a8648.patch?full_index=1";
> +      hash = "sha256-zl+xIoYVjf13La53ocrL0ztx48sdJfWN1Y6px6Hgf9Q=";
> +    })
> +  ];

```suggestion
  patches = [
    # TODO: Remove at next release
    (fetchpatch2 {
      url = "https://github.com/explosion/cython-blis/commit/1498af063ea924e2e2334a3f5ab49ae1a66a8648.patch?full_index=1";
      hash = "sha256-zl+xIoYVjf13La53ocrL0ztx48sdJfWN1Y6px6Hgf9Q=";
    })
  ];
```
