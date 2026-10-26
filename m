From: "grindhold" <grindhold@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] limesurvey: 6.15.14+250924 -> 7.7.0+261020
Date: Mon, 26 Oct 2026 17:35:08 +0000
Message-ID: <579310.patch.843df2a68376@nixpkgs.nixlore.dev>
In-Reply-To: <579310@nixpkgs.nixlore.dev>
References: <579310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579310/commits/843df2a68376b799991f6d01e697fa8996d74dc4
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
