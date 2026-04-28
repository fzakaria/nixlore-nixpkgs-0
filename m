From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qoi: 0-unstable-2026-02-14 -> 0-unstable-2026-04-21
Date: Tue, 28 Apr 2026 03:23:08 +0000
Message-ID: <514303.patch.9837c133671f@nixpkgs.nixlore.dev>
In-Reply-To: <514303@nixpkgs.nixlore.dev>
References: <514303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514303/commits/9837c133671fe9414ae2bf0c28d82efb01b3e98b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qoi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qoi/package.nix b/pkgs/by-name/qo/qoi/package.nix
index a0714cfdbb91..feceac3d0311 100644
--- a/pkgs/by-name/qo/qoi/package.nix
+++ b/pkgs/by-name/qo/qoi/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qoi";
-  version = "0-unstable-2026-02-14"; # no upstream version yet.
+  version = "0-unstable-2026-04-21"; # no upstream version yet.
 
   src = fetchFromGitHub {
     owner = "phoboslab";
     repo = "qoi";
-    rev = "6fff9b70dd79b12f808b0acc5cb44fde9998725e";
-    hash = "sha256-pw/lflPXLVdM/Qg685/nAlGt5bQC5WU6t496z6xWHx0=";
+    rev = "e084ec009b38c755acc40fe31d3f83ee17935b9d";
+    hash = "sha256-sPwmpkMo++Eo33fsiLHY6QYScXQNCucQyNPJdDysgFw=";
   };
 
   patches = [
