From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-configurator: 5.1.0 -> 9.0.0
Date: Thu, 22 Jan 2026 23:55:43 +0000
Message-ID: <482805.rc2719081786@nixpkgs.nixlore.dev>
In-Reply-To: <482805.patch.f2b374925248@nixpkgs.nixlore.dev>
References: <482805@nixpkgs.nixlore.dev> <482805.patch.f2b374925248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482805#discussion_r2719081786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inav-configurator/package.nix b/pkgs/by-name/in/inav-configurator/package.nix
> @@ -27,24 +28,30 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
>      runHook preInstall
>  
>      mkdir -p $out/bin \
>               $out/opt/${pname}
>  
> -    cp -r inav-configurator $out/opt/inav-configurator/
> +    cp -r INAV\ Configurator-linux-x64/* $out/opt/${pname}/

```suggestion
    cp -r INAV\ Configurator-linux-x64/* $out/opt/inav-configurator/
```
