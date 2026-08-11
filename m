From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photogimp: init at 3.1
Date: Tue, 11 Aug 2026 17:50:21 +0000
Message-ID: <551111.rc3760390768@nixpkgs.nixlore.dev>
In-Reply-To: <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
References: <551111@nixpkgs.nixlore.dev> <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551111#discussion_r3760390768
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photogimp/package.nix b/pkgs/by-name/ph/photogimp/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  gimp,
> +  makeWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +}:
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
We try to use this pattern instead of `rec` because it's more flexible.
