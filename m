From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ar: 1.0.0 -> 1.0.1
Date: Wed, 08 Oct 2025 18:08:44 +0000
Message-ID: <450013.patch.e9e2335a0cd2@nixpkgs.nixlore.dev>
In-Reply-To: <450013@nixpkgs.nixlore.dev>
References: <450013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450013/commits/e9e2335a0cd27bde51927abdbc5b7f3ddcb5384e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ar/default.nix b/pkgs/development/python-modules/ar/default.nix
index 50b9cb39874f..420b0e17e648 100644
--- a/pkgs/development/python-modules/ar/default.nix
+++ b/pkgs/development/python-modules/ar/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "ar";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vidstige";
     repo = "ar";
     tag = "v${version}";
-    hash = "sha256-azbqlSO5YE6zMrDoVNLDyGeed5H4mSyNEE02AmoZIDs=";
+    hash = "sha256-uaEkp2uCiRMj8pTBgA6NESJO3Eh5pVc+FfX/enIBcNA=";
   };
 
   build-system = [
