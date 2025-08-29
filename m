From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webdataset: 0.2.107 -> 0.3.2
Date: Fri, 29 Aug 2025 08:47:38 +0000
Message-ID: <438173.patch.3deb3f78d9c1@nixpkgs.nixlore.dev>
In-Reply-To: <438173@nixpkgs.nixlore.dev>
References: <438173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438173/commits/3deb3f78d9c173fde416a1facec2a648431002ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webdataset/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webdataset/default.nix b/pkgs/development/python-modules/webdataset/default.nix
index 50cea1cba689..9e152dd5483f 100644
--- a/pkgs/development/python-modules/webdataset/default.nix
+++ b/pkgs/development/python-modules/webdataset/default.nix
@@ -22,14 +22,14 @@
 }:
 buildPythonPackage rec {
   pname = "webdataset";
-  version = "0.2.107";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "webdataset";
     repo = "webdataset";
     tag = "v${version}";
-    hash = "sha256-L9RUQItmW/7O/eTst2Sl/415EP4Jo662bKWbYA6p5bk=";
+    hash = "sha256-gjZTLf0MqSNCxyAd0H1vCF4ZptIRlY2G3l6KGTwp/Ek=";
   };
 
   build-system = [
