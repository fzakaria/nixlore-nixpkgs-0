From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma-admin-fe: fix node-sass related build failure
Date: Sat, 03 Oct 2026 20:28:01 +0000
Message-ID: <569953.patch.7632faaa7860@nixpkgs.nixlore.dev>
In-Reply-To: <569953@nixpkgs.nixlore.dev>
References: <569953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569953/commits/7632faaa78602bc842ed702d0787f089a1733124
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace node-sass (which has been deprecated for a while now and doesn't
build with modern libsass) with dart-sass to fix the build.
---
 ...sass-instead-of-deprecated-node-sass.patch | 15509 ++++++++++++++++
 .../0002-Fix-use-of-deprecated-deep.patch     |    25 +
 .../ak/akkoma-admin-fe/missing-hashes.json    |    14 +
 pkgs/by-name/ak/akkoma-admin-fe/package.nix   |    15 +-
 4 files changed, 15557 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ak/akkoma-admin-fe/0001-Use-sass-instead-of-deprecated-node-sass.patch
 create mode 100644 pkgs/by-name/ak/akkoma-admin-fe/0002-Fix-use-of-deprecated-deep.patch
 create mode 100644 pkgs/by-name/ak/akkoma-admin-fe/missing-hashes.json

[nixlore: this patch is 577743 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ak/akkoma-admin-fe/0001-Use-sass-instead-of-deprecated-node-sass.patch b/pkgs/by-name/ak/akkoma-admin-fe/0001-Use-sass-instead-of-deprecated-node-sass.patch
diff --git a/pkgs/by-name/ak/akkoma-admin-fe/0002-Fix-use-of-deprecated-deep.patch b/pkgs/by-name/ak/akkoma-admin-fe/0002-Fix-use-of-deprecated-deep.patch
diff --git a/pkgs/by-name/ak/akkoma-admin-fe/missing-hashes.json b/pkgs/by-name/ak/akkoma-admin-fe/missing-hashes.json
diff --git a/pkgs/by-name/ak/akkoma-admin-fe/package.nix b/pkgs/by-name/ak/akkoma-admin-fe/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7632faaa78602bc842ed702d0787f089a1733124.patch
