From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.praw: 7.8.1 -> 7.8.2
Date: Mon, 08 Jun 2026 04:18:03 +0000
Message-ID: <529380.patch.8a9d012ea5f5@nixpkgs.nixlore.dev>
In-Reply-To: <529380@nixpkgs.nixlore.dev>
References: <529380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529380/commits/8a9d012ea5f574056eb233f19135fa2b76e6613a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/praw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/praw/default.nix b/pkgs/development/python-modules/praw/default.nix
index 89a818e3c763..01da49ee8c86 100644
--- a/pkgs/development/python-modules/praw/default.nix
+++ b/pkgs/development/python-modules/praw/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "praw";
-  version = "7.8.1";
+  version = "7.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "praw-dev";
     repo = "praw";
     tag = "v${version}";
-    hash = "sha256-jxF7rlMwKIKwyYv35vYWAdtClsVhnIkywoyMQeggGBc=";
+    hash = "sha256-mAXRLo8xBTigtXYRbc6qxjjoRJ0+v0DZeLEwLISh2PE=";
   };
 
   patches = [
