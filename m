From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bork: 10.0.3 -> 11.0.0
Date: Thu, 26 Mar 2026 21:36:39 +0000
Message-ID: <503864.patch.b86fb42395c5@nixpkgs.nixlore.dev>
In-Reply-To: <503864@nixpkgs.nixlore.dev>
References: <503864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503864/commits/b86fb42395c5d8b81b7d4892db0d103c86110f4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bork/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bork/default.nix b/pkgs/development/python-modules/bork/default.nix
index 1a7e437eae07..f8b681b6f322 100644
--- a/pkgs/development/python-modules/bork/default.nix
+++ b/pkgs/development/python-modules/bork/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "bork";
-  version = "10.0.3";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "duckinator";
     repo = "bork";
     tag = "v${version}";
-    hash = "sha256-/euPRR6TRCAAl42CHePfUr+9Kh271iLjTayUR1S/FBg=";
+    hash = "sha256-VashMByAdoRa/uWBGgtsJtd4LcG8hwq/naDXxW+nSg8=";
   };
 
   build-system = [
