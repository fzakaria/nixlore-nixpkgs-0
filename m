From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Sun, 31 Aug 2025 19:25:35 +0000
Message-ID: <438978.rc2312597544@nixpkgs.nixlore.dev>
In-Reply-To: <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2312597544
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "eiffelstudio-bin";
> +  version = version;
> +  src = fetchTarball {
> +    url = "mirror://sourceforge/eiffelstudio/EiffelStudio%20${version}/Build_${build}/Eiffel_${version}_gpl_${build}-${platform}.tar.bz2";
> +    sha256 = "sha256:1m96qg581m1hfjaycc0i0v96vlhs7y0nl9slxk0qb24x3ki2xpjf";

```suggestion
    hash = "";
```
also generate hash from a build error (`nix-build -A eiffel-studio-bin.src`)
