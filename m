From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Fri, 01 May 2026 06:35:18 +0000
Message-ID: <504935.c4358171495@nixpkgs.nixlore.dev>
In-Reply-To: <504935@nixpkgs.nixlore.dev>
References: <504935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504935#issuecomment-4358171495
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/geospatial 

* [Outdated packages](https://repology.org/projects/?maintainer=ivan.mincik%40gmail.com&inrepo=nix_unstable&outdated=1) - few packages outdated - OK
* [Vulnerable packages](https://repology.org/projects/?maintainer=ivan.mincik%40gmail.com&inrepo=nix_unstable&vulnerable=on) - no packages - GOOD
* [Linux builds](https://github.com/imincik/nix-utils/actions/runs/25151792251) - all packages are building - GOOD
* [Darwin builds](https://github.com/imincik/nix-utils/actions/runs/25151953708) - multiple packages failing on dependencies, GDAL, the most important lib is failing due to [arrow-cpp](https://cache.nixos.org/log/m28lbib22df86b2qsfnd6865gcf0n1wp-arrow-cpp-23.0.0.drv)- single test is failing - BAD
