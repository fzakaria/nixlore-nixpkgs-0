From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] br-laser: fix build with cmake 4
Date: Thu, 09 Oct 2025 20:24:09 +0000
Message-ID: <450422.rc2417875228@nixpkgs.nixlore.dev>
In-Reply-To: <450422.patch.ae7fc6c591a9@nixpkgs.nixlore.dev>
References: <450422@nixpkgs.nixlore.dev> <450422.patch.ae7fc6c591a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450422#discussion_r2417875228
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
> @@ -18,6 +19,14 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/Owl-Maintain/brlaser/pull/43/commits/c50b645ca9dbd0fbb4dcbb914de0b7efb26c1c9b.patch";
> +      hash = "sha256-1AAoaSGGeoXm5/8tW0j4z07G/K9iX1i4g22oTcBnmMI=";
> +    })
> +  ];
> +
> +

```suggestion
```
Looks like you have an extra empty line here
