From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golazo: init at 0.18.0
Date: Wed, 04 Feb 2026 22:12:44 +0000
Message-ID: <486479.rc2766201532@nixpkgs.nixlore.dev>
In-Reply-To: <486479.rc2766109124@nixpkgs.nixlore.dev>
References: <486479@nixpkgs.nixlore.dev> <486479.rc2766109124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486479#discussion_r2766201532
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  gitUpdater,
> +  libnotify,
> +  ...
> +}:

Oops, thanks for noticing that! Just force-pushed a fix
