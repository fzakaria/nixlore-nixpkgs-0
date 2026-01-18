From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isocodes: 4.19.0 -> 4.20.1
Date: Sun, 18 Jan 2026 20:54:21 +0000
Message-ID: <479355.rc2702718069@nixpkgs.nixlore.dev>
In-Reply-To: <479355.patch.1cdde768801c@nixpkgs.nixlore.dev>
References: <479355@nixpkgs.nixlore.dev> <479355.patch.1cdde768801c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479355#discussion_r2702718069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isocodes/package.nix b/pkgs/by-name/is/isocodes/package.nix
> @@ -3,28 +3,34 @@
> [...]
>    pname = "iso-codes";
> -  version = "4.19.0";
> +  version = "4.20.1";
>  
>    src = fetchurl {
>      url =
>        with finalAttrs;
>        "https://salsa.debian.org/iso-codes-team/iso-codes/-/archive/v${version}/${pname}-v${version}.tar.gz";

```suggestion
      "https://salsa.debian.org/iso-codes-team/iso-codes/-/archive/v${version}/iso-codes-v${version}.tar.gz";
```
