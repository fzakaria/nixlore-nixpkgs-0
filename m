From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Thu, 08 Oct 2026 18:35:48 +0000
Message-ID: <571418.rc4222771705@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4222771705
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +        "Photography"
> +      ];
> +      mimeTypes = [
> +        "application/x-photocraft"
> +        "image/vnd.adobe.photoshop"
> +        "image/x-psd"
> +        "image/png"
> +        "image/jpeg"

Missing a whole bunch of MIME types: see full list [here](https://github.com/storytold/photocraft/blob/c833294e34124eb8025de91627eb5a2d3a50f422/packaging/linux/ai.storyteller.photocraft.desktop#L14)
