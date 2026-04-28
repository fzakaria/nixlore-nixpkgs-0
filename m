From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlisp: change upstream to Debian
Date: Tue, 28 Apr 2026 06:18:45 +0000
Message-ID: <514276.rc3151964840@nixpkgs.nixlore.dev>
In-Reply-To: <514276.patch.6958643cd7fd@nixpkgs.nixlore.dev>
References: <514276@nixpkgs.nixlore.dev> <514276.patch.6958643cd7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514276#discussion_r3151964840
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
> @@ -6,12 +6,14 @@
> [...]
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "newlisp";
>    version = "10.7.5";
>  
>    src = fetchurl {
> -    url = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}.tgz";
> +    # url = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}.tgz";
> +    url = "http://deb.debian.org/debian/pool/main/n/newlisp/newlisp_${finalAttrs.version}.orig.tar.gz";

```suggestion
    url = "http://deb.debian.org/debian/pool/main/n/newlisp/newlisp_${finalAttrs.version}.orig.tar.gz";
```
