From: "SumitKumar-17" <sumitkumar@kgpian.iitkgp.ac.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchutils: 0.4.2 -> 0.4.4 (#446436)
Date: Sat, 27 Sep 2025 15:10:43 +0000
Message-ID: <446670.patch.d2905e3ba842@nixpkgs.nixlore.dev>
In-Reply-To: <446670@nixpkgs.nixlore.dev>
References: <446670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446670/commits/d2905e3ba8427dc14908824b891d00db41b0b2a1
X-GitHub-Login: SumitKumar-17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.

.
---
 pkgs/tools/text/patchutils/0.4.2.nix   | 2 +-
 pkgs/tools/text/patchutils/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/patchutils/0.4.2.nix b/pkgs/tools/text/patchutils/0.4.2.nix
index 18625c2d9822..8602bdb473f6 100644
--- a/pkgs/tools/text/patchutils/0.4.2.nix
+++ b/pkgs/tools/text/patchutils/0.4.2.nix
@@ -3,7 +3,7 @@
 callPackage ./generic.nix (
   args
   // {
-    version = "0.4.2";
+    version = "0.4.4";
     sha256 = "sha256-iHWwll/jPeYriQ9s15O+f6/kGk5VLtv2QfH+1eu/Re0=";
     # for gitdiff
     extraBuildInputs = [ python3 ];
diff --git a/pkgs/tools/text/patchutils/default.nix b/pkgs/tools/text/patchutils/default.nix
index c79b1d7110c7..54b020b10cd5 100644
--- a/pkgs/tools/text/patchutils/default.nix
+++ b/pkgs/tools/text/patchutils/default.nix
@@ -3,7 +3,7 @@
 callPackage ./generic.nix (
   args
   // {
-    version = "0.3.4";
-    sha256 = "0xp8mcfyi5nmb5a2zi5ibmyshxkb1zv1dgmnyn413m7ahgdx8mfg";
+    version = "0.4.2";
+    sha256 = "iHWwll/jPeYriQ9s15O+f6/kGk5VLtv2QfH+1eu/Re0=";
   }
 )
