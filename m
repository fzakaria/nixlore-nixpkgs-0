From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-sitelen-pona: init at 1.1.0
Date: Thu, 18 Jun 2026 16:24:44 +0000
Message-ID: <513522.rc3437390293@nixpkgs.nixlore.dev>
In-Reply-To: <513522.patch.9c805854bcb7@nixpkgs.nixlore.dev>
References: <513522@nixpkgs.nixlore.dev> <513522.patch.9c805854bcb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513522#discussion_r3437390293
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix b/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  libime,
> +  fcitx5,
> +  qt6Packages,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

fixed-point attrs are more desired, when supported by the builder (here they definitely are)
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
