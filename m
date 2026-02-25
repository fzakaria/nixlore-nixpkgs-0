From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpxsee: 15.10 -> 15.11
Date: Wed, 25 Feb 2026 19:20:09 +0000
Message-ID: <493859.rc2854916795@nixpkgs.nixlore.dev>
In-Reply-To: <493859.rc2851860348@nixpkgs.nixlore.dev>
References: <493859@nixpkgs.nixlore.dev> <493859.rc2851860348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493859#discussion_r2854916795
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpxsee/package.nix b/pkgs/by-name/gp/gpxsee/package.nix
> @@ -38,10 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
>      qtWrapperArgs+=(''${gappsWrapperArgs[@]})
>    '';
>  
> -  preConfigure = ''
> -    lrelease gpxsee.pro

```
       > Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
       > Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
       > If this causes problems, reconfigure your locale. See the locale(1) manual
       > for more information.
```
I guess it's common problem for many packages and should be properly fixed rather than hiding.
