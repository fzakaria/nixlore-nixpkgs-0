From: "vavakado" <vavakado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hinoirisetr: init at 1.6.3
Date: Tue, 19 May 2026 17:12:24 +0000
Message-ID: <521988.rc3268185331@nixpkgs.nixlore.dev>
In-Reply-To: <521988.rc3268054418@nixpkgs.nixlore.dev>
References: <521988@nixpkgs.nixlore.dev> <521988.rc3268054418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521988#discussion_r3268185331
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hinoirisetr/package.nix b/pkgs/by-name/hi/hinoirisetr/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  lib,
> +  libnotify,
> +  pandoc,
> +  patchelf,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

okay! i'm gonna fix that now
