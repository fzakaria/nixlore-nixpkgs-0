From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sebaubuntu-libs: 2.0.0 -> 2.1.0
Date: Thu, 22 Oct 2026 09:14:08 +0000
Message-ID: <577255.patch.cffd37854b4b@nixpkgs.nixlore.dev>
In-Reply-To: <577255@nixpkgs.nixlore.dev>
References: <577255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577255/commits/cffd37854b4b252c9f4d46800e3a93178bda1ed3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sebaubuntu-libs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sebaubuntu-libs/default.nix b/pkgs/development/python-modules/sebaubuntu-libs/default.nix
index 91a1429d2bcd..409b539bf070 100644
--- a/pkgs/development/python-modules/sebaubuntu-libs/default.nix
+++ b/pkgs/development/python-modules/sebaubuntu-libs/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sebaubuntu-libs";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sebaubuntu-python";
     repo = "sebaubuntu_libs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LV7Me+GmgOvDh0XGoLaftCKtP/fnB5xVqb8nArOMIys=";
+    hash = "sha256-XttPNkvGNOamLv6pEpYco9/8ORRzsX7c/s1KdVXljik=";
   };
 
   build-system = [
