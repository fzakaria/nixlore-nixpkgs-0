From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sun, 18 Oct 2026 21:08:14 +0000
Message-ID: <571418.rc4308744116@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4308744116
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +        "psd"
> +        "photoshop"
> +        "layers"
> +        "retouch"
> +        "paint"
> +      ];
> +      mimeTypes = [
> +        "application/x-photocraft"

Add `application/x-krita` (https://github.com/storytold/photocraft/commit/0a32b3593d8348d37e302ddfa40689bb524ce831), `image/x-paintnet` (https://github.com/storytold/photocraft/commit/db0fb078628210cc1ec68b5540f6fed669b5af3f), `image/openraster` (https://github.com/storytold/photocraft/commit/7722172585a01cbdb93c06f0f5ff2634fcb17999)
