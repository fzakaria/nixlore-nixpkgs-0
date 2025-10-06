From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] aspell: Move to by-name, refactor, add withDicts helper
Date: Mon, 06 Oct 2025 16:44:54 +0000
Message-ID: <444755.rc2407400432@nixpkgs.nixlore.dev>
In-Reply-To: <444755.patch.e7ac53f0c282@nixpkgs.nixlore.dev>
References: <444755@nixpkgs.nixlore.dev> <444755.patch.e7ac53f0c282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444755#discussion_r2407400432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aspell/package.nix b/pkgs/by-name/as/aspell/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +  searchNixProfiles ? true,
> +  callPackage,
> +  aspellDicts,
> +}:
> +let
> +  # Source for u-deva.cmap and u-deva.cset: use the Marathi
> +  # dictionary like Debian does.

Can we link a source for that?
