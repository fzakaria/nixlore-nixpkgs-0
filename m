From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.edge-tts: 7.3.1 -> 7.4.1
Date: Mon, 30 Nov 2026 05:48:11 +0000
Message-ID: <595394.patch.7d7f7ab15717@nixpkgs.nixlore.dev>
In-Reply-To: <595394@nixpkgs.nixlore.dev>
References: <595394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595394/commits/7d7f7ab15717fc718629867f43f73535da56c928
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edge-tts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/edge-tts/default.nix b/pkgs/development/python-modules/edge-tts/default.nix
index c4977eba6ba1..2d3ee4b202e2 100644
--- a/pkgs/development/python-modules/edge-tts/default.nix
+++ b/pkgs/development/python-modules/edge-tts/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "edge-tts";
-  version = "7.3.1";
+  version = "7.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rany2";
     repo = "edge-tts";
     tag = version;
-    hash = "sha256-1Ji1IqOC3iB36N00Ud6LRXyAwRbUrm5iFd1MyCxkbVc=";
+    hash = "sha256-Ot8kMsIJYAxfMPGy631qHsMgyGZrR4FG9xyCy79Cv5k=";
   };
 
   build-system = [
