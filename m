From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcl8690cdw: 1.3.0-0 -> 1.5.0-3
Date: Sun, 15 Mar 2026 23:40:03 +0000
Message-ID: <498450.rc2937542399@nixpkgs.nixlore.dev>
In-Reply-To: <498450.patch.a9aabd6f6660@nixpkgs.nixlore.dev>
References: <498450@nixpkgs.nixlore.dev> <498450.patch.a9aabd6f6660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498450#discussion_r2937542399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
> @@ -13,11 +13,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mfcl8690cdwcupswrapper";
> -  version = "1.4.0-0";
> +  version = "1.5.0-3";
>  
>    src = fetchurl {
>      url = "http://download.brother.com/welcome/dlf103250/${pname}-${version}.i386.deb";

```suggestion
    url = "http://download.brother.com/welcome/dlf103250/mfcl8690cdwcupswrapper-${version}.i386.deb";
```
