From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan-wrapped: add license
Date: Sat, 12 Sep 2026 04:54:35 +0000
Message-ID: <562115.rc3995163002@nixpkgs.nixlore.dev>
In-Reply-To: <562115.patch.90438ba47781@nixpkgs.nixlore.dev>
References: <562115@nixpkgs.nixlore.dev> <562115.patch.90438ba47781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562115#discussion_r3995163002
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcan/wrapper.nix b/pkgs/by-name/ar/arcan/wrapper.nix
> @@ -25,6 +25,10 @@ symlinkJoin {
>          --set ARCAN_SCRIPTPATH "${placeholder "out"}/share/arcan/scripts/"
>      done
>    '';
> +
> +  meta = arcan.meta // {
> +    description = arcan.meta.description;

```suggestion
    description = arcan.meta.description;
    outputsToInstall = [ "out" ];
```
