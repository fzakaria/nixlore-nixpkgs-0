From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ament-package: 0.18.2 -> 0.16.5
Date: Wed, 21 Jan 2026 23:12:34 +0000
Message-ID: <482471.patch.04910337c7ce@nixpkgs.nixlore.dev>
In-Reply-To: <482471@nixpkgs.nixlore.dev>
References: <482471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482471/commits/04910337c7cec0bfeb622d7171012fdd9985dbdb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ament-package/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ament-package/default.nix b/pkgs/development/python-modules/ament-package/default.nix
index 4cd2b540770b..51776602dff0 100644
--- a/pkgs/development/python-modules/ament-package/default.nix
+++ b/pkgs/development/python-modules/ament-package/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "ament-package";
-  version = "0.18.2";
+  version = "0.16.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ament";
     repo = "ament_package";
     tag = version;
-    hash = "sha256-m0tDgbjytBKhdqZrSmhKHRm69BZK54NHWmo+O5J8m6Q=";
+    hash = "sha256-DPW6XMQr6W5340oAilmfMswaPdMInCZ2tsQ/ayM3Xlk=";
   };
 
   build-system = [
