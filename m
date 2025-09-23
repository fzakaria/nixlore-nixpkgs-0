From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce NVIDIA(Mellanox) firmware and infiniband management tooling
Date: Tue, 23 Sep 2025 19:08:25 +0000
Message-ID: <440834.rc2373219903@nixpkgs.nixlore.dev>
In-Reply-To: <440834.patch.2ba161a195c4@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev> <440834.patch.2ba161a195c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834#discussion_r2373219903
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ib-mgmt/package.nix b/pkgs/by-name/ib/ib-mgmt/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  stdenv,
> +  fetchurl,
> +  lib,
> +  p7zip,
> +  patchelf,
> +  zlib,
> +  glibc,
> +  ...

```suggestion
```

The callPackage interface generally expects a fixed set of arguments (and below).
