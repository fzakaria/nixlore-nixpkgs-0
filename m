From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 11:11:21 +0000
Message-ID: <477797.rc2675788948@nixpkgs.nixlore.dev>
In-Reply-To: <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2675788948
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  libX11,
> +  autoconf,
> +  automake,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "netgen-vlsi";

We can keep this in `pkgs/by-name/ne/netgen-vlsi` to avoid conflict with [pkgs/by-name/ne/netgen](https://github.com/NixOS/nixpkgs/blob/5912c1772a44e31bf1c63c0390b90501e5026886/pkgs/by-name/ne/netgen/package.nix#L202), but I think it's more accurate to call this `netgen` since that's the [project name](https://github.com/RTimothyEdwards/netgen).


```suggestion
  pname = "netgen";
```
