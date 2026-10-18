From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sun, 18 Oct 2026 21:09:59 +0000
Message-ID: <571418.rc4308749742@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4308749742
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +    patchelf
> +    makeWrapper
> +    copyDesktopItems
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "ai.storyteller.photocraft";

This is now `PhotoCraft` (https://github.com/storytold/photocraft/commit/1f1ddb2a47055d9c266902bfcb088fe59bc69615)
