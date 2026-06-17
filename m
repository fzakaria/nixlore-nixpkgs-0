From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: init at 1.5.2
Date: Wed, 17 Jun 2026 19:59:17 +0000
Message-ID: <531299.rc3431078069@nixpkgs.nixlore.dev>
In-Reply-To: <531299.patch.cc55273de485@nixpkgs.nixlore.dev>
References: <531299@nixpkgs.nixlore.dev> <531299.patch.cc55273de485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531299#discussion_r3431078069
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  fetchurl,
> +  makeWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  unzip,
> +  jre,
> +}:
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
