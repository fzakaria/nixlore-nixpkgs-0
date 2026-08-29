From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.streamcontroller-streamdeck: 0.2.0 -> 0.2.1
Date: Sat, 29 Aug 2026 18:59:03 +0000
Message-ID: <557787.patch.a3a04caff978@nixpkgs.nixlore.dev>
In-Reply-To: <557787@nixpkgs.nixlore.dev>
References: <557787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557787/commits/a3a04caff978954729a8a5f3c97d6741103da7a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/streamcontroller-streamdeck/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix b/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
index f49d0813c227..886595103f56 100644
--- a/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
+++ b/pkgs/development/python-modules/streamcontroller-streamdeck/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "streamcontroller-streamdeck";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "streamcontroller_streamdeck";
-    hash = "sha256-uQdRdznrlK38mfhbBhw0yzvpnpmtCMXqjWPkSFbDgMs=";
+    hash = "sha256-gY7sXc8cMQOFkuhOmn79tDIrVYC1gsLvbfln9sf7hsk=";
   };
 
   patches = [
