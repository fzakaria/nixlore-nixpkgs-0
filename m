From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 6.19.0 -> 7.0.0
Date: Sat, 25 Apr 2026 06:02:45 +0000
Message-ID: <513175.rc3141548971@nixpkgs.nixlore.dev>
In-Reply-To: <513175.rc3141356691@nixpkgs.nixlore.dev>
References: <513175@nixpkgs.nixlore.dev> <513175.rc3141356691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513175#discussion_r3141548971
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
> @@ -18,22 +18,13 @@
> [...]
>    pname = "iproute2";
> -  version = "6.19.0";
> +  version = "7.0.0";
>  
>    src = fetchurl {
> -    url = "mirror://kernel/linux/utils/net/${pname}/${pname}-${version}.tar.xz";
> -    hash = "sha256-kzIhPTVIC2RwhqcMMC3oVo3oNFWph3TTXeIWxM4ZEAY=";
> +    url = "mirror://kernel/linux/utils/net/${pname}/${pname}-v${version}.tar.xz";

Perfect! Updated the branch to use the usual path.
