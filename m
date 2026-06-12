From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mace-torch: init at 0.3.16
Date: Fri, 12 Jun 2026 09:59:27 +0000
Message-ID: <530757.rc3402395903@nixpkgs.nixlore.dev>
In-Reply-To: <530757.rc3402059292@nixpkgs.nixlore.dev>
References: <530757@nixpkgs.nixlore.dev> <530757.rc3402059292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530757#discussion_r3402395903
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matscipy/ase-filters-compat.patch b/pkgs/development/python-modules/matscipy/ase-filters-compat.patch
> @@ -0,0 +1,295 @@
> +diff --git a/matscipy/calculators/fitting.py b/matscipy/calculators/fitting.py

I forgot to check upstream. The fix is already merged: https://github.com/libAtoms/matscipy/pull/301

I dropped the vendored patch and migrated to `fetchpatch`.
