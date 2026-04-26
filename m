From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hol: k.14 -> 4-trindemossen-2
Date: Sun, 26 Apr 2026 20:25:31 +0000
Message-ID: <509573.rc3144108308@nixpkgs.nixlore.dev>
In-Reply-To: <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
References: <509573@nixpkgs.nixlore.dev> <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509573#discussion_r3144108308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
> @@ -50,30 +56,30 @@ stdenv.mkDerivation {
> [...]
> -    for f in tools/buildutils.sml help/src-sml/DOT;
> -    do
> -      substituteInPlace $f --replace "\"/usr/bin/dot\"" "\"${graphviz}/bin/dot\""
> -    done
> +    poly < tools/smart-configure.sml
> 
> -    #sed -i -e "/compute/,999 d" tools/build-sequence # for testing
> +    jobs=''${enableParallelBuilding:+$NIX_BUILD_CORES}

```suggestion
```
