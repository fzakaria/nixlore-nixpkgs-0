From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.edge-tts: 7.4.1 -> 7.4.2
Date: Thu, 10 Dec 2026 07:11:45 +0000
Message-ID: <600191.patch.1b41988bcf81@nixpkgs.nixlore.dev>
In-Reply-To: <600191@nixpkgs.nixlore.dev>
References: <600191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600191/commits/1b41988bcf81b1c5d88e00f152a026f36d149d73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edge-tts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/edge-tts/default.nix b/pkgs/development/python-modules/edge-tts/default.nix
index 2d3ee4b202e2..4c2eaa989466 100644
--- a/pkgs/development/python-modules/edge-tts/default.nix
+++ b/pkgs/development/python-modules/edge-tts/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "edge-tts";
-  version = "7.4.1";
+  version = "7.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rany2";
     repo = "edge-tts";
     tag = version;
-    hash = "sha256-Ot8kMsIJYAxfMPGy631qHsMgyGZrR4FG9xyCy79Cv5k=";
+    hash = "sha256-YHxArxdYUXijR5PTrv/KofOzBs4hQ0mw82xjlT5UJd8=";
   };
 
   build-system = [
