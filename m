From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mesen: 0-unstable-2026-04-20 -> 0-unstable-2026-11-25
Date: Fri, 04 Dec 2026 23:44:18 +0000
Message-ID: <597721.patch.bbf4a5281eb8@nixpkgs.nixlore.dev>
In-Reply-To: <597721@nixpkgs.nixlore.dev>
References: <597721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597721/commits/bbf4a5281eb8f7b59edb928c289114be6ccf667a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mesen.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mesen.nix b/pkgs/by-name/li/libretroPackages/cores/mesen.nix
index 4975d6c2a37d..37d7e12c534b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mesen.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mesen.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mesen";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mesen";
-    rev = "0102910c39ad1a62bc3f784466f3f67ca9eae335";
-    hash = "sha256-fDGG6U+yhpbcvKuSN30F0dM+NCXlPTPULNEqTZTL/Vc=";
+    rev = "db07fcfce64cb09e95b4c61bff39d94c457eeddb";
+    hash = "sha256-/U6wqjC/CfMGXICieMd0pIK3Moi4wLZwcDC0tqr3ayw=";
   };
 
   makefile = "Makefile";
