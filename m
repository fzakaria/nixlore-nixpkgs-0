From: "grindhold" <grindhold@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesurvey: 6.15.14+250924 -> 7.7.0+261020
Date: Mon, 26 Oct 2026 17:51:17 +0000
Message-ID: <579315.patch.b7d9fcdf96be@nixpkgs.nixlore.dev>
In-Reply-To: <579315@nixpkgs.nixlore.dev>
References: <579315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579315/commits/b7d9fcdf96be95dd9c7dc45eba1d6beb24b49f05
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limesurvey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limesurvey/package.nix b/pkgs/by-name/li/limesurvey/package.nix
index 2949020b38e0..aeaae90e88f7 100644
--- a/pkgs/by-name/li/limesurvey/package.nix
+++ b/pkgs/by-name/li/limesurvey/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "limesurvey";
-  version = "6.15.14+250924";
+  version = "7.7.0+261020";
 
   src = fetchFromGitHub {
     owner = "LimeSurvey";
     repo = "LimeSurvey";
     tag = version;
-    hash = "sha256-xxK6JEgeBVIj8CGb0qSzwfO1Se9+jMtGB9V3rsc9bBU=";
+    hash = "sha256-FfSS+A2OjzhQK+qq2lMmoy8S4ALit1BdmrHwBcTUhec=";
   };
 
   phpConfig = writeText "config.php" ''
