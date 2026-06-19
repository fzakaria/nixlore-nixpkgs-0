From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iproute2: 7.0.0 -> 7.1.0
Date: Fri, 19 Jun 2026 12:06:29 +0000
Message-ID: <532442.rc3442348351@nixpkgs.nixlore.dev>
In-Reply-To: <532442.patch.b73c4eaf76f8@nixpkgs.nixlore.dev>
References: <532442@nixpkgs.nixlore.dev> <532442.patch.b73c4eaf76f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532442#discussion_r3442348351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
> @@ -18,11 +18,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "iproute2";
> -  version = "7.0.0";
> +  version = "7.1.0";
>  
>    src = fetchurl {
>      url = "mirror://kernel/linux/utils/net/${pname}/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://kernel/linux/utils/net/iproute2/iproute2-${version}.tar.xz";
```
