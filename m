From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sun, 18 Oct 2026 21:10:29 +0000
Message-ID: <571418.rc4308751347@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4308751347
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +      desktopName = "PhotoCraft";
> +      genericName = "Image Editor";
> +      comment = "Edit photos and layered PSD documents";
> +      exec = "photocraft %F";
> +      tryExec = "photocraft";
> +      icon = "ai.storyteller.photocraft";
> +      terminal = false;
> +      startupNotify = true;

This is now `false` (https://github.com/storytold/photocraft/commit/92007866052ee6d70dad032e07ed410e84895bb7)
