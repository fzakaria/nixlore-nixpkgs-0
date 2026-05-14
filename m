From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-ext-applet-clipboard-manager: init at 0-unstable-2026-03-04
Date: Thu, 14 May 2026 05:39:34 +0000
Message-ID: <496706.rc3239320008@nixpkgs.nixlore.dev>
In-Reply-To: <496706.patch.d56008996ae1@nixpkgs.nixlore.dev>
References: <496706@nixpkgs.nixlore.dev> <496706.patch.d56008996ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496706#discussion_r3239320008
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix b/pkgs/by-name/co/cosmic-ext-applet-clipboard-manager/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  just,
> +  libxkbcommon,
> +  wayland,
> +  stdenv,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
