From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Mon, 19 Oct 2026 22:43:12 +0000
Message-ID: <571418.rc4319614787@nixpkgs.nixlore.dev>
In-Reply-To: <571418.rc4319519691@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.rc4319519691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4319614787
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  patchelf,
> +  makeWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  versionCheckHook,
> +  craft-fonts,

Is that actually required? It seems like that's something that upstream is doing for their own CI, since they distribute fully-packaged AppImages and Flatpaks.
