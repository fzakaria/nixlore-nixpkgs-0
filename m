From: "Necior" <Necior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior3: 3.4.2 -> 3.5.0
Date: Mon, 17 Aug 2026 20:32:17 +0000
Message-ID: <553645.rc3798597363@nixpkgs.nixlore.dev>
In-Reply-To: <553645.patch.e78efecc9bd7@nixpkgs.nixlore.dev>
References: <553645@nixpkgs.nixlore.dev> <553645.patch.e78efecc9bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553645#discussion_r3798597363
X-GitHub-Login: Necior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
> @@ -25,18 +26,26 @@
> [...]
> -    hash = "sha256-03HG8AGe6PJ516zL23iNjGUYmGOZa8NuFljb1ll2pjs=";
> +    hash = "sha256-vNi/gVzIzTXuuPkWNimDwPJG7COWJATzGaT6J4UrrTk=";
>    };
> +  patches = [
> +    # Installs properly Bash scripts, just like fish. See:
> +    # https://github.com/GothenburgBitFactory/taskwarrior/pull/4173
> +    (fetchpatch {
> +      url = "https://github.com/GothenburgBitFactory/taskwarrior/commit/7fcc121b5d6bf9bf33e4523621481e3565e896df.patch";

This commit is not part of the https://github.com/GothenburgBitFactory/taskwarrior repo.

The linked PR already got merged. Can we please use https://github.com/GothenburgBitFactory/taskwarrior/commit/c1958786deb9be8b245b4fc4c3efd0258cd70782 instead?
