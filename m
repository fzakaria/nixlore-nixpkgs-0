From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: backport cmake-4 fix
Date: Mon, 27 Oct 2025 07:53:26 +0000
Message-ID: <456096.rc2464711469@nixpkgs.nixlore.dev>
In-Reply-To: <456096.patch.9245cfdd2df7@nixpkgs.nixlore.dev>
References: <456096@nixpkgs.nixlore.dev> <456096.patch.9245cfdd2df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456096#discussion_r2464711469
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
> @@ -28,6 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-EOoVJYefX2pQ2Zz9bLD1RS47u/+7ZWTMwZYha0juF64=";
>    };
>  
> +  patches = [
> +    # cmake-4 support
> +    (fetchpatch {
> +      name = "cmake-4.patch";
> +      url = "https://github.com/BlitterStudio/amiberry/commit/dbd85a37147603875b9ca51a9409c65a26c0d60a.patch";

```suggestion
      url = "https://github.com/BlitterStudio/amiberry/commit/dbd85a37147603875b9ca51a9409c65a26c0d60a.patch?full_index=1";
```
