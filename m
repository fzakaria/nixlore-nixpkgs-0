From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan-wrapped: add license
Date: Fri, 11 Sep 2026 18:56:20 +0000
Message-ID: <562115.rc3992457272@nixpkgs.nixlore.dev>
In-Reply-To: <562115.rc3986372971@nixpkgs.nixlore.dev>
References: <562115@nixpkgs.nixlore.dev> <562115.rc3986372971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562115#discussion_r3992457272
X-GitHub-Login: GraysonTinker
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

Feels mildly strange, but I have no particular objection. Made that change. Adding only license also has the position meta accurately set, FWIW.
