From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meeko: 0.7.1 -> 0.8.0
Date: Sat, 05 Sep 2026 19:26:23 +0000
Message-ID: <560303.patch.d6136b7a3c39@nixpkgs.nixlore.dev>
In-Reply-To: <560303@nixpkgs.nixlore.dev>
References: <560303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560303/commits/d6136b7a3c39d39f1ced2e7977e2319f65312882
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meeko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meeko/default.nix b/pkgs/development/python-modules/meeko/default.nix
index 4e5488582859..b153336a17ba 100644
--- a/pkgs/development/python-modules/meeko/default.nix
+++ b/pkgs/development/python-modules/meeko/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "meeko";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "forlilab";
     repo = "Meeko";
     tag = "v${version}";
-    hash = "sha256-ObGUUNzfK2k37uJ/aY3DHf9BlJ1nzqTe6tHvV2rj1og=";
+    hash = "sha256-gtYh61HLyaUdjaJPZ1GSA0uN6QoHOYa92m+NQKSF4ds=";
   };
 
   build-system = [
