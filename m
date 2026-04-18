From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.navbar-card: use finalAttrs, add update script, support aarch64-linux
Date: Sat, 18 Apr 2026 22:37:40 +0000
Message-ID: <508170.rc3105943402@nixpkgs.nixlore.dev>
In-Reply-To: <508170.patch.3559bcc40a08@nixpkgs.nixlore.dev>
References: <508170@nixpkgs.nixlore.dev> <508170.patch.3559bcc40a08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508170#discussion_r3105943402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
> @@ -57,15 +57,11 @@ let
>      # Required else we get errors that our fixed-output derivation references store paths
>      dontFixup = true;
>  
> -    outputHash = "sha256-3IGzPEUPVnlD/K8a3Mp53vBEkTdlvrEYNpWCA/rIBwc=";
> +    outputHash = "sha256-F8nNDBl/BYhtwggaZd61oibYE4j5u7WPVjLG8P4UEcc=";
>      outputHashAlgo = "sha256";

```suggestion
```
nit
