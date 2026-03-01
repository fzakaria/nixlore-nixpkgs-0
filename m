From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr-xilinx: init at 0.8.2-unstable-2026-02-25
Date: Sun, 01 Mar 2026 10:55:54 +0000
Message-ID: <494173.rc2868823700@nixpkgs.nixlore.dev>
In-Reply-To: <494173.patch.982fdfe48eb5@nixpkgs.nixlore.dev>
References: <494173@nixpkgs.nixlore.dev> <494173.patch.982fdfe48eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494173#discussion_r2868823700
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr-xilinx/package.nix b/pkgs/by-name/ne/nextpnr-xilinx/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    gitMinimal
> +    python312
> +  ];
> +
> +  buildInputs = [
> +    python312Packages.boost

continuing from https://github.com/NixOS/nixpkgs/pull/494173#discussion_r2855950651

Documentation avoids wasting man hours :+1:

```suggestion
    # Newer python fails with 'No version of Boost::Python 3.x could be found'
    python312Packages.boost
```
