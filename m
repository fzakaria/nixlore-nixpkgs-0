From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Thu, 08 Oct 2026 18:34:59 +0000
Message-ID: <571418.rc4222764213@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4222764213
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "ai.storyteller.photocraft";
> +      desktopName = "PhotoCraft";
> +      genericName = "Image Editor";
> +      comment = "Edit photos and layered PSD documents";
> +      exec = "photocraft %F";

Missing `tryExec = "photocraft"` ([source](https://github.com/storytold/photocraft/blob/c833294e34124eb8025de91627eb5a2d3a50f422/packaging/linux/ai.storyteller.photocraft.desktop#L7))
