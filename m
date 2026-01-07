From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruiser: init at 5.7.1
Date: Wed, 07 Jan 2026 12:53:18 +0000
Message-ID: <454192.rc2668327907@nixpkgs.nixlore.dev>
In-Reply-To: <454192.rc2659270162@nixpkgs.nixlore.dev>
References: <454192@nixpkgs.nixlore.dev> <454192.rc2659270162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454192#discussion_r2668327907
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cruiser/package.nix b/pkgs/by-name/cr/cruiser/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  makeDesktopItem,
> +  copyDesktopItems,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "cruiser";
> +  version = "5.7.1";

Thanks for flagging this. I also noticed upstream appears to remove older GitHub releases, and I couldn’t find a stable mirror or otherwise permanent source for the release artifacts. Arch's AUR package also downloads directly from the GitHub release page: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=cruiser

I agree this would likely break regularly unless we can rely on a stable download source, so I’m fine to hold off on adding it for now.
