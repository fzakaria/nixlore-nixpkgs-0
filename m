From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshtasticd: init at 2.6.11.25
Date: Wed, 26 Nov 2025 16:27:49 +0000
Message-ID: <465275.rc2565665761@nixpkgs.nixlore.dev>
In-Reply-To: <465275.rc2565550023@nixpkgs.nixlore.dev>
References: <465275@nixpkgs.nixlore.dev> <465275.rc2565550023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465275#discussion_r2565665761
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshtasticd-bin/package.nix b/pkgs/by-name/me/meshtasticd-bin/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  libuv,
> +  libxkbcommon,
> +  udevCheckHook,
> +  ulfius,
> +  yaml-cpp,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "meshtasticd-bin";

If you have a way to package it easily, let me know, I'll do it
