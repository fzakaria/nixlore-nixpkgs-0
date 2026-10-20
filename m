From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Tue, 20 Oct 2026 10:21:29 +0000
Message-ID: <571418.rc4323908820@nixpkgs.nixlore.dev>
In-Reply-To: <571418.rc4319519691@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.rc4319519691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4323908820
X-GitHub-Login: gaelj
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

If it builds and runs fine it should be ok, I guess
