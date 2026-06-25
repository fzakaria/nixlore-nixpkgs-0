From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inventree: 1.3.0 -> 1.3.3
Date: Thu, 25 Jun 2026 10:43:15 +0000
Message-ID: <535236.patch.e64ceeb7276d@nixpkgs.nixlore.dev>
In-Reply-To: <535236@nixpkgs.nixlore.dev>
References: <535236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535236/commits/e64ceeb7276d440d727ed3d5cf2b42f4cd8556a4
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bde1ef100af9c5586ad3292b6328cb4be7e2a3b)
---
 pkgs/by-name/in/inventree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
index 8395a06f3d56..b40201deee1e 100644
--- a/pkgs/by-name/in/inventree/package.nix
+++ b/pkgs/by-name/in/inventree/package.nix
@@ -14,12 +14,12 @@
 }:
 let
 
-  version = "1.3.0";
+  version = "1.3.3";
   src = fetchFromGitHub {
     owner = "inventree";
     repo = "inventree";
     tag = "${version}";
-    hash = "sha256-nsGqfm7XTwHblvqHmsMo8yQgl7ZtbtPdjOfrpXSQbn0=";
+    hash = "sha256-Xh3YcVz5OLQ596uWUEac87CKi62xgr63dYiYb6U6qXQ=";
     postCheckout = ''
       git -C $out rev-parse HEAD > $out/commit_hash.txt
       git -C $out show -s --format=%cd --date=short HEAD > $out/commit_date.txt
