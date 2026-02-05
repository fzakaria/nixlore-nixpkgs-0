From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cedille: remove broken package
Date: Thu, 05 Feb 2026 19:35:01 +0000
Message-ID: <487235.rc2770814768@nixpkgs.nixlore.dev>
In-Reply-To: <487235.rc2770799779@nixpkgs.nixlore.dev>
References: <487235@nixpkgs.nixlore.dev> <487235.rc2770799779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487235#discussion_r2770814768
X-GitHub-Login: jian-lin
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

It should.  But it probably does not matter.  I guess there is no user of it since it has been broken for a long time.
