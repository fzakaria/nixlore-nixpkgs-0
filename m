From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cedille: remove broken package
Date: Thu, 05 Feb 2026 19:30:25 +0000
Message-ID: <487235.rc2770799779@nixpkgs.nixlore.dev>
In-Reply-To: <487235.patch.b34c4fe99f2b@nixpkgs.nixlore.dev>
References: <487235@nixpkgs.nixlore.dev> <487235.patch.b34c4fe99f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487235#discussion_r2770799779
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -47,9 +47,6 @@ lib.packagesFromDirectoryRecursive {
>  
>    zstd = callPackage ./manual-packages/zstd { inherit (pkgs) zstd; };
>  
> -  # From old emacsPackages (pre emacsPackagesNg)
> -  cedille = callPackage ./manual-packages/cedille { inherit (pkgs) cedille; };

@jian-lin should this be put under aliases below?
