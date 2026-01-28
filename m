From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdelay: add build options, add mrtnvgr to maintainers
Date: Wed, 28 Jan 2026 15:13:41 +0000
Message-ID: <484721.rc2737111781@nixpkgs.nixlore.dev>
In-Reply-To: <484721.patch.8bda40129065@nixpkgs.nixlore.dev>
References: <484721@nixpkgs.nixlore.dev> <484721.patch.8bda40129065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484721#discussion_r2737111781
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
> @@ -73,13 +80,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  NIX_LDFLAGS = [
> +    "-lX11"
> +  ];
> +
>    installPhase = ''
>      runHook preInstall
>  
>      mkdir -p $out/lib/vst3 $out/lib/lv2

This line should go, same in the other PR's
