From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rPackages: update CRAN and BioC
Date: Sat, 11 Jul 2026 14:37:38 +0000
Message-ID: <540767.patch.632ed99fc1d6@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767/commits/632ed99fc1d66f2a72e1513d84f4f71ffaedf3f4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |   928 +
 .../r-modules/bioc-experiment-packages.json   |   464 +-
 pkgs/development/r-modules/bioc-packages.json |  2924 +-
 pkgs/development/r-modules/cran-packages.json | 52760 +++++++++++++---
 4 files changed, 46777 insertions(+), 10299 deletions(-)

[nixlore: this patch is 8357081 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/632ed99fc1d66f2a72e1513d84f4f71ffaedf3f4.patch
