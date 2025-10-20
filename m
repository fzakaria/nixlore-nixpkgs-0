From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesurvey: 6.15.14+250924 -> 7.5.1+261007
Date: Mon, 20 Oct 2025 10:56:06 +0000
Message-ID: <453817.patch.2a862212335d@nixpkgs.nixlore.dev>
In-Reply-To: <453817@nixpkgs.nixlore.dev>
References: <453817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453817/commits/2a862212335d119c85ea8540726af0d146b0fc24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limesurvey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limesurvey/package.nix b/pkgs/by-name/li/limesurvey/package.nix
index 2949020b38e0..3484c8f3ee15 100644
--- a/pkgs/by-name/li/limesurvey/package.nix
+++ b/pkgs/by-name/li/limesurvey/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "limesurvey";
-  version = "6.15.14+250924";
+  version = "7.5.1+261007";
 
   src = fetchFromGitHub {
     owner = "LimeSurvey";
     repo = "LimeSurvey";
     tag = version;
-    hash = "sha256-xxK6JEgeBVIj8CGb0qSzwfO1Se9+jMtGB9V3rsc9bBU=";
+    hash = "sha256-Q5HTG7fQs6ZgjZm+nE+nV48ce0NAxdyq2rixCrmR+ck=";
   };
 
   phpConfig = writeText "config.php" ''
