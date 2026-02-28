From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-auth: 0.10.0 -> 0.10.2
Date: Sat, 28 Feb 2026 09:09:50 +0000
Message-ID: <495138.patch.ffabfd1c6b4f@nixpkgs.nixlore.dev>
In-Reply-To: <495138@nixpkgs.nixlore.dev>
References: <495138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495138/commits/ffabfd1c6b4fe536ab9494380e111af53ad7ad84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-auth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-auth/default.nix b/pkgs/development/python-modules/swh-auth/default.nix
index 8f0ae143bae2..d1a6ca3d299e 100644
--- a/pkgs/development/python-modules/swh-auth/default.nix
+++ b/pkgs/development/python-modules/swh-auth/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-auth";
-  version = "0.10.0";
+  version = "0.10.2";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-auth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8ctd5D7zT66oVNZlvRIs8pN7Fe2BhTgC+S9p1HBDO9E=";
+    hash = "sha256-fRkhSpgguBff+vIOploi8i2qzd9qmsswiC62rIcY5bE=";
   };
 
   build-system = [
