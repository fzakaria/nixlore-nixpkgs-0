From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add: nightdiamond cursor
Date: Wed, 24 Sep 2025 03:52:50 +0000
Message-ID: <445590.rc2374059262@nixpkgs.nixlore.dev>
In-Reply-To: <445590.r3260731708@nixpkgs.nixlore.dev>
References: <445590@nixpkgs.nixlore.dev> <445590.r3260731708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445590#discussion_r2374059262
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nightdiamond-cursors/default.nix b/pkgs/data/icons/nightdiamond-cursors/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "0ebf3b8993312e4c55261d361a0506164706a28d";
> +    hash = "sha256-huruHo5w7Qrte1+nIiz+P1xPNDGrv5/eByHwaSlZYwQ=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/icons
> +    cp -r * $out/share/icons

```suggestion
    cp -r NightDiamond-* $out/share/icons
```
this way you only copy the themes
