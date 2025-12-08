From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: Move to by-name for easier maintenance
Date: Mon, 08 Dec 2025 08:41:16 +0000
Message-ID: <468897.rc2597598478@nixpkgs.nixlore.dev>
In-Reply-To: <468897.rc2597559190@nixpkgs.nixlore.dev>
References: <468897@nixpkgs.nixlore.dev> <468897.rc2597559190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468897#discussion_r2597598478
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13583,38 +13583,6 @@ with pkgs;
> [...]
> -  # and a small version of that
> -  kicad-unstable-small = kicad.override {
> -    pname = "kicad-unstable-small";
> -    stable = false;
> -    with3d = false;
> -  };
> -
> -  kicadAddons = recurseIntoAttrs (callPackage ../applications/science/electronics/kicad/addons { });

Sorry, forgot to make it a draft. Still working on it an learning the proper structure.
