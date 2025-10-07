From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tianshou: 2.0.0 -> 2.0.1
Date: Tue, 07 Oct 2025 01:30:55 +0000
Message-ID: <449311.patch.dbf1c1ed67c3@nixpkgs.nixlore.dev>
In-Reply-To: <449311@nixpkgs.nixlore.dev>
References: <449311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449311/commits/dbf1c1ed67c383b1bb5b6c58dd8a9eb57d426fb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tianshou/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tianshou/default.nix b/pkgs/development/python-modules/tianshou/default.nix
index c6861b965d34..1f04c55b3015 100644
--- a/pkgs/development/python-modules/tianshou/default.nix
+++ b/pkgs/development/python-modules/tianshou/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage rec {
   pname = "tianshou";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thu-ml";
     repo = "tianshou";
     tag = "v${version}";
-    hash = "sha256-loE2klM989yZbPZ3Uun3xnGsDHrEZhzk1R0/PcH/1nM=";
+    hash = "sha256-JLVdW3batThynbMGOevaBSnWxK4BcBcrONJK+FWJhF4=";
   };
 
   pythonRelaxDeps = [
