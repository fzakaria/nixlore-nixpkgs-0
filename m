From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soloist: 1.3.9 -> 1.3.10
Date: Wed, 28 Oct 2026 16:12:05 +0000
Message-ID: <580112.patch.d556c4a7d51c@nixpkgs.nixlore.dev>
In-Reply-To: <580112@nixpkgs.nixlore.dev>
References: <580112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580112/commits/d556c4a7d51ca53cf10a71a6a8c2fdac91cc69c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soloist/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/soloist/package.nix b/pkgs/by-name/so/soloist/package.nix
index f77e09dfabda..b7711f717172 100644
--- a/pkgs/by-name/so/soloist/package.nix
+++ b/pkgs/by-name/so/soloist/package.nix
@@ -15,18 +15,18 @@ let
   # Machine snapshots; update.sh mints fresh ones on update.
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://web.archive.org/web/20261015152245id_/https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
-      hash = "sha256-/4XIdw5zvoVjQ4pHkpNIAJvfDPxhdFhBJMFGSjljijU=";
+      url = "https://web.archive.org/web/20261028155813id_/https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
+      hash = "sha256-aphaWtAfIGQNfrmbjZD8NcPiiPireQ9molDhX9JtuyQ=";
     };
     aarch64-linux = fetchurl {
-      url = "https://web.archive.org/web/20261015152256id_/https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";
-      hash = "sha256-2r/48K1cH0MtYS4K2myKUBBFKt4MxhF4+1woTc64VAI=";
+      url = "https://web.archive.org/web/20261028155928id_/https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";
+      hash = "sha256-m7oribkKCinYRhU6x5e5EJghBNxBg/1/bLIVBVjq7Z0=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "soloist";
-  version = "1.3.9";
+  version = "1.3.10";
 
   strictDeps = true;
   __structuredAttrs = true;
