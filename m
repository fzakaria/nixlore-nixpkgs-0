From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.streamcontroller-streamdeck: 0.1.5 -> 0.1.7
Date: Sat, 27 Jun 2026 13:19:41 +0000
Message-ID: <536038.patch.3bc4f3bcad97@nixpkgs.nixlore.dev>
In-Reply-To: <536038@nixpkgs.nixlore.dev>
References: <536038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536038/commits/3bc4f3bcad973fb4dd167ef8f76c901fcebed428
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/streamcontroller-streamdeck/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix b/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
index 0838aba51775..fdd2c81f76b9 100644
--- a/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
+++ b/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "streamcontroller-streamdeck";
-  version = "0.1.5";
+  version = "0.1.7";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "streamcontroller_streamdeck";
-    hash = "sha256-JSDCg9PLDqxM1KdoCEnYzJip71re6rdS/mLn6fsGn9E=";
+    hash = "sha256-n8MYXsuWGSfOTnYrFItwkQaZlBQvPOwt1GdNP4MDjnY=";
   };
 
   patches = [
