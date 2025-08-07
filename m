From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igs-client: init at 0-unstable-2025-07-14
Date: Thu, 07 Aug 2025 04:30:44 +0000
Message-ID: <431563.rc2259001193@nixpkgs.nixlore.dev>
In-Reply-To: <431563.rc2258981349@nixpkgs.nixlore.dev>
References: <431563@nixpkgs.nixlore.dev> <431563.rc2258981349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431563#discussion_r2259001193
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igs-client/package.nix b/pkgs/by-name/ig/igs-client/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  electron,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  versionCheckHook,
> +  nix-update-script,
> +  makeWrapper,

What? Is that an accident? `makeWrapper` is used.
