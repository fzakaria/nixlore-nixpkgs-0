From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo: no IFD
Date: Sat, 28 Mar 2026 20:59:07 +0000
Message-ID: <502944.rc3005318665@nixpkgs.nixlore.dev>
In-Reply-To: <502944.patch.5e2fa65c2daa@nixpkgs.nixlore.dev>
References: <502944@nixpkgs.nixlore.dev> <502944.patch.5e2fa65c2daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502944#discussion_r3005318665
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -10,29 +10,22 @@ let
>  
>    settingsFormat = pkgs.formats.json { };
>  
> -  rawDefaultConfig = lib.importJSON (
> +  rawDefaultConfig =

```suggestion
  defaultConfig =
```
