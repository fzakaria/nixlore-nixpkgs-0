From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sfxr-qt: switch to catch2
Date: Thu, 04 Dec 2025 06:54:48 +0000
Message-ID: <467748.patch.4cc1e8f8d6b7@nixpkgs.nixlore.dev>
In-Reply-To: <467748@nixpkgs.nixlore.dev>
References: <467748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467748/commits/4cc1e8f8d6b7fdfa714e2e5d161750189600052b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sfxr-qt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/sfxr-qt/default.nix b/pkgs/applications/audio/sfxr-qt/default.nix
index e1caae7c8024..c75b7384bdab 100644
--- a/pkgs/applications/audio/sfxr-qt/default.nix
+++ b/pkgs/applications/audio/sfxr-qt/default.nix
@@ -8,7 +8,7 @@
   qtquickcontrols2,
   SDL,
   python3,
-  catch2_3,
+  catch2,
   callPackage,
   nixosTests,
 }:
@@ -44,7 +44,7 @@ mkDerivation rec {
   ];
 
   checkInputs = [
-    catch2_3
+    catch2
   ];
 
   cmakeFlags = [
