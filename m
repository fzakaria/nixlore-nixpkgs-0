From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dpdk: 25.07 -> 26.03
Date: Sun, 28 Jun 2026 21:02:16 +0000
Message-ID: <534604.rc3488531650@nixpkgs.nixlore.dev>
In-Reply-To: <534604.patch.58d658e12082@nixpkgs.nixlore.dev>
References: <534604@nixpkgs.nixlore.dev> <534604.patch.58d658e12082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534604#discussion_r3488531650
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odp-dpdk/package.nix b/pkgs/by-name/od/odp-dpdk/package.nix
> @@ -18,39 +17,27 @@
> [...]
>    libnl,
> +  nix-update-script,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "odp-dpdk";
> -  version = "1.46.0.0_DPDK_22.11";
> +  version = "1.50.0.0_DPDK_24.11";

```suggestion
  version = "1.50.0.0_DPDK_24.11";
  
  __structuredAttrs = true;
  strictDeps = true;
```
