From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan-wrapped: add license
Date: Fri, 11 Sep 2026 19:06:44 +0000
Message-ID: <562115.rc3992535566@nixpkgs.nixlore.dev>
In-Reply-To: <562115.rc3986372971@nixpkgs.nixlore.dev>
References: <562115@nixpkgs.nixlore.dev> <562115.rc3986372971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562115#discussion_r3992535566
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

```
'Refusing to evaluate package 'arcan-all-wrapped-0.7.1' in \pkgs/by-name/ar/arcan/wrapper.nix:30 because it has invalid meta.outputsToInstall'
```
