From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-lua: migrate to by-name
Date: Tue, 09 Jun 2026 16:11:50 +0000
Message-ID: <529962.rc3382153215@nixpkgs.nixlore.dev>
In-Reply-To: <529962.patch.a552f494b9da@nixpkgs.nixlore.dev>
References: <529962@nixpkgs.nixlore.dev> <529962.patch.a552f494b9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529962#discussion_r3382153215
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-lua/package.nix b/pkgs/by-name/fc/fcitx5-lua/package.nix
> @@ -27,6 +35,10 @@ stdenv.mkDerivation rec {
>      gettext
>    ];
>  
> +  cmakeFlags = [

Why?
