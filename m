From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcgnomes: 3.103.2 -> 3.103.4
Date: Mon, 07 Dec 2026 23:02:08 +0000
Message-ID: <598991.patch.c9fbe43d603b@nixpkgs.nixlore.dev>
In-Reply-To: <598991@nixpkgs.nixlore.dev>
References: <598991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598991/commits/c9fbe43d603b000bd0f6251c7d4d7f7cbbde4b05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mhcgnomes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcgnomes/default.nix b/pkgs/development/python-modules/mhcgnomes/default.nix
index f5db56c834df..9ad26ad1a45a 100644
--- a/pkgs/development/python-modules/mhcgnomes/default.nix
+++ b/pkgs/development/python-modules/mhcgnomes/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcgnomes";
-  version = "3.103.2";
+  version = "3.103.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pirl-unc";
     repo = "mhcgnomes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WIJamKG+VToqIl4Rx5kOYSC7GXkCDY829/ywc1GXLKE=";
+    hash = "sha256-2Ou04sAVMnANbJQN019+2Ku8veoTqoi+Ilv+i1dKuFo=";
   };
 
   build-system = [
