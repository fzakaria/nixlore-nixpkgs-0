From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nano: 9.0 -> 9.1
Date: Thu, 25 Jun 2026 08:33:14 +0000
Message-ID: <535023.rc3472968540@nixpkgs.nixlore.dev>
In-Reply-To: <535023.patch.d1700adc89d1@nixpkgs.nixlore.dev>
References: <535023@nixpkgs.nixlore.dev> <535023.patch.d1700adc89d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535023#discussion_r3472968540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nano/package.nix b/pkgs/by-name/na/nano/package.nix
> @@ -31,11 +31,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "nano";
> -  version = "9.0";
> +  version = "9.1";
>  
>    src = fetchurl {
>      url = "mirror://gnu/nano/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://gnu/nano/nano-${version}.tar.xz";
```
