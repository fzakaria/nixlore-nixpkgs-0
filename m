From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grooveauthor: init at 1.1.3
Date: Sat, 06 Dec 2025 18:26:07 +0000
Message-ID: <443511.rc2595237341@nixpkgs.nixlore.dev>
In-Reply-To: <443511.rc2595001855@nixpkgs.nixlore.dev>
References: <443511@nixpkgs.nixlore.dev> <443511.rc2595001855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443511#discussion_r2595237341
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grooveauthor-bin/package.nix b/pkgs/by-name/gr/grooveauthor-bin/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  wrapGAppsHook3,
> +  alsa-lib,
> +  dotnetCorePackages,
> +  gtk3,
> +  libGL,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "grooveauthor-bin";

Thanks, fixed.
