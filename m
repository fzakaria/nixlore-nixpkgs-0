From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domoticz: 2026.2-unstable-2026-07-09 -> 2026.3
Date: Mon, 10 Aug 2026 17:34:25 +0000
Message-ID: <548931.rc3751873934@nixpkgs.nixlore.dev>
In-Reply-To: <548931.patch.b4c4b65a75e6@nixpkgs.nixlore.dev>
References: <548931@nixpkgs.nixlore.dev> <548931.patch.b4c4b65a75e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548931#discussion_r3751873934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
> @@ -19,17 +19,18 @@
>    cereal,
>    minizip,
>    versionCheckHook,
> +  nix-update-script,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
