From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Wed, 28 Oct 2026 17:46:22 +0000
Message-ID: <528088.rc4404085548@nixpkgs.nixlore.dev>
In-Reply-To: <528088.rc4386055173@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev> <528088.rc4386055173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#discussion_r4404085548
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6908,37 +6917,13 @@ with pkgs;
> [...]
> -        generateSplicesForMkScope
> -        pkgsHostTarget
> -        kdePackages
> -        ;
> -      inherit stdenv;
> -    }
> -  );
> +  qt6Packages = recurseIntoAttrs (callPackage ./qt6-packages.nix { });

I see. Disregard then!
