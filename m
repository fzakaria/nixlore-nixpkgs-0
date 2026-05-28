From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazyspotify: init at 0.5.1
Date: Thu, 28 May 2026 20:14:59 +0000
Message-ID: <524059.rc3320381718@nixpkgs.nixlore.dev>
In-Reply-To: <524059.patch.134397760f23@nixpkgs.nixlore.dev>
References: <524059@nixpkgs.nixlore.dev> <524059.patch.134397760f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524059#discussion_r3320381718
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyspotify/package.nix b/pkgs/by-name/la/lazyspotify/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  callPackage,
> +  fetchFromGitHub,
> +  lib,
> +  versionCheckHook,
> +}:
> +let
> +  daemon = callPackage ./go-librespot.nix { };
> +in

Remove this from here and move it to the parameters.
