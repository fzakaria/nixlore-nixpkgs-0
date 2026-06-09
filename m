From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-lua: migrate to by-name
Date: Tue, 09 Jun 2026 16:11:22 +0000
Message-ID: <529962.rc3382149800@nixpkgs.nixlore.dev>
In-Reply-To: <529962.patch.a552f494b9da@nixpkgs.nixlore.dev>
References: <529962@nixpkgs.nixlore.dev> <529962.patch.a552f494b9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529962#discussion_r3382149800
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-lua/package.nix b/pkgs/by-name/fc/fcitx5-lua/package.nix
> @@ -6,17 +6,25 @@
> [...]
> +  lua5_3,
>    gettext,
>  }:
> -stdenv.mkDerivation rec {
> +
> +let
> +  lua = lua5_3;
> +in

```suggestion
```
