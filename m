From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc16, gccgo16, gfortran16, gnat16: init at 16.1.0
Date: Sat, 02 May 2026 07:20:39 +0000
Message-ID: <515185.rc3176308272@nixpkgs.nixlore.dev>
In-Reply-To: <515185.patch.bd427e1bbea9@nixpkgs.nixlore.dev>
References: <515185@nixpkgs.nixlore.dev> <515185.patch.bd427e1bbea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515185#discussion_r3176308272
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4004,6 +4034,7 @@ with pkgs;
>    gnat13Packages = recurseIntoAttrs (callPackage ./ada-packages.nix { gnat = buildPackages.gnat13; });
>    gnat14Packages = recurseIntoAttrs (callPackage ./ada-packages.nix { gnat = buildPackages.gnat14; });
>    gnat15Packages = recurseIntoAttrs (callPackage ./ada-packages.nix { gnat = buildPackages.gnat15; });
> +  gnat16Packages = recurseIntoAttrs (callPackage ./ada-packages.nix { gnat = buildPackages.gnat15; });

This likely needs to be:
```suggestion
  gnat16Packages = recurseIntoAttrs (callPackage ./ada-packages.nix { gnat = buildPackages.gnat16; });
```
Also, will likely need to update the sources for the various gnat packages.
