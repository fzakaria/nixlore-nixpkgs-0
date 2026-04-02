From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextpnr: 0.9-unstable-2026-02-08 -> 0.10
Date: Thu, 02 Apr 2026 09:34:32 +0000
Message-ID: <500969.rc3026970134@nixpkgs.nixlore.dev>
In-Reply-To: <500969.patch.b5da6a11050b@nixpkgs.nixlore.dev>
References: <500969@nixpkgs.nixlore.dev> <500969.patch.b5da6a11050b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500969#discussion_r3026970134
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
> @@ -41,8 +40,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "YosysHQ";
>      repo = "nextpnr";
> -    rev = "35f14336c042a9aa86cc66221434262fbb02034e";
> -    hash = "sha256-5Fn/Y+pjhnGFcZsCN7XZN0nPB9u/BIr+lxgrCC5pnpE=";
> +    tag = "${pname}-${version}";

```suggestion
    tag = "nextpnr-${finalAttrs.version}";
```
Better to hard code `pname` here.
