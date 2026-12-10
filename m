From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokuwiki: 2026-07-14c -> 2026-07-14d
Date: Thu, 10 Dec 2026 03:50:10 +0000
Message-ID: <600139.patch.033bfba0bc2f@nixpkgs.nixlore.dev>
In-Reply-To: <600139@nixpkgs.nixlore.dev>
References: <600139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600139/commits/033bfba0bc2f92466d52a8500ca9a5c2a3897215
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokuwiki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dokuwiki/package.nix b/pkgs/by-name/do/dokuwiki/package.nix
index 79a40f6b3ae2..a77b33881f36 100644
--- a/pkgs/by-name/do/dokuwiki/package.nix
+++ b/pkgs/by-name/do/dokuwiki/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dokuwiki";
-  version = "2026-07-14c";
+  version = "2026-07-14d";
 
   src = fetchFromGitHub {
     owner = "dokuwiki";
     repo = "dokuwiki";
     rev = "release-${finalAttrs.version}";
-    sha256 = "sha256-84kMuFTWYo6Cjd6qpkZsLZoECIP9IzSrc9dX1uKMp0M=";
+    sha256 = "sha256-MoWhHjRYKdHAYMAich35kVwZTdtb0Zfiw6edo48IRZk=";
   };
 
   preload = writeText "preload.php" ''
