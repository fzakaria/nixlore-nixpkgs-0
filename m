From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Wed, 26 Aug 2026 03:06:05 +0000
Message-ID: <556081.rc3859316722@nixpkgs.nixlore.dev>
In-Reply-To: <556081.patch.3514a2b8a9ce@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev> <556081.patch.3514a2b8a9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081#discussion_r3859316722
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64ap/package.nix b/pkgs/by-name/sm/sm64ap/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    ln -s ${baseRom} ./baserom.${region}.z64
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp build/${region}_pc/sm64.${region}.f3dex2e $out/bin/sm64ex

```suggestion
    cp build/${region}_pc/sm64.${region}.f3dex2e $out/bin/sm64ap
```
