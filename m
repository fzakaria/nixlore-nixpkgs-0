From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rocketchat-api: 3.8.0 -> 3.8.1
Date: Sun, 29 Nov 2026 04:50:56 +0000
Message-ID: <594887.patch.d67ec48e511e@nixpkgs.nixlore.dev>
In-Reply-To: <594887@nixpkgs.nixlore.dev>
References: <594887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594887/commits/d67ec48e511e0eb04528ce2ae3858dd25b63a034
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rocketchat-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rocketchat-api/default.nix b/pkgs/development/python-modules/rocketchat-api/default.nix
index b45e5f8f0612..fccd79a14cc3 100644
--- a/pkgs/development/python-modules/rocketchat-api/default.nix
+++ b/pkgs/development/python-modules/rocketchat-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rocketchat-api";
-  version = "3.8.0";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jadolg";
     repo = "rocketchat_API";
     tag = finalAttrs.version;
-    hash = "sha256-Huf/nLRDRI4X/j9XbnyCadMx+bEsVTA7aB99QhQNlNU=";
+    hash = "sha256-RCBXMVD5NB0DMqGGbJKSV6K2mVsRbxVx8y4scnAcTgw=";
   };
 
   build-system = [
