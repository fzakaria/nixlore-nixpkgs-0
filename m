From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pem: 23.1.0 -> 26.1.0
Date: Sun, 06 Dec 2026 22:52:44 +0000
Message-ID: <598494.patch.e794fe448500@nixpkgs.nixlore.dev>
In-Reply-To: <598494@nixpkgs.nixlore.dev>
References: <598494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598494/commits/e794fe448500946daf2a8410bae8c2f94e427f15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pem/default.nix b/pkgs/development/python-modules/pem/default.nix
index 8986c046e8ff..f703c144e497 100644
--- a/pkgs/development/python-modules/pem/default.nix
+++ b/pkgs/development/python-modules/pem/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pem";
-  version = "23.1.0";
+  version = "26.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hynek";
     repo = "pem";
     tag = version;
-    hash = "sha256-rVYlnvISGugh9qvf3mdrIyELmeOUU4g6291HeoMkoQc=";
+    hash = "sha256-SdTfiRVmW2eVwiBdK5/fngws5AyWR2sTuRx7Xxy8Ba0=";
   };
 
   nativeBuildInputs = [
