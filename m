From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.av_13: 13.1.0 -> 16.0.1
Date: Sun, 23 Nov 2025 20:54:54 +0000
Message-ID: <464377.patch.97b34a3aeba7@nixpkgs.nixlore.dev>
In-Reply-To: <464377@nixpkgs.nixlore.dev>
References: <464377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464377/commits/97b34a3aeba7addad2e8e5d048cf90fb888b0319
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/av_13/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/av_13/default.nix b/pkgs/development/python-modules/av_13/default.nix
index 333aee52270c..d6bbfaf6665a 100644
--- a/pkgs/development/python-modules/av_13/default.nix
+++ b/pkgs/development/python-modules/av_13/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "av";
-  version = "13.1.0";
+  version = "16.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyAV-Org";
     repo = "PyAV";
     tag = "v${version}";
-    hash = "sha256-x2a9SC4uRplC6p0cD7fZcepFpRidbr6JJEEOaGSWl60=";
+    hash = "sha256-iFKDDOJzCynaqwHIjykfh82diGiuOjWytwU3dq1J9PA=";
   };
 
   build-system = [
