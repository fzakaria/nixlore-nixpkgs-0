From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan-wrapped: add license
Date: Fri, 11 Sep 2026 13:46:31 +0000
Message-ID: <562115.rc3989737820@nixpkgs.nixlore.dev>
In-Reply-To: <562115.rc3986372971@nixpkgs.nixlore.dev>
References: <562115@nixpkgs.nixlore.dev> <562115.rc3986372971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562115#discussion_r3989737820
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcan/wrapper.nix b/pkgs/by-name/ar/arcan/wrapper.nix
> @@ -25,6 +25,8 @@ symlinkJoin {
>          --set ARCAN_SCRIPTPATH "${placeholder "out"}/share/arcan/scripts/"
>      done
>    '';
> +
> +  meta.license = arcan.meta.license;

Alternatively you can just inherit everything, which achieves the same affect. But I think this is good too and the first time I've seen this 👀
