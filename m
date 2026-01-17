From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coulr: 2.1.0 -> 2.2.0
Date: Sat, 17 Jan 2026 00:39:36 +0000
Message-ID: <480861.patch.ec8ab341fec8@nixpkgs.nixlore.dev>
In-Reply-To: <480861@nixpkgs.nixlore.dev>
References: <480861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480861/commits/ec8ab341fec8c08bf5947a92edb45ed0cb5023f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coulr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coulr/package.nix b/pkgs/by-name/co/coulr/package.nix
index ba9cdc61901e..8ea74c98e985 100644
--- a/pkgs/by-name/co/coulr/package.nix
+++ b/pkgs/by-name/co/coulr/package.nix
@@ -17,7 +17,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "coulr";
-  version = "2.1.0";
+  version = "2.2.0";
 
   pyproject = false;
   dontWrapGApps = true;
@@ -26,7 +26,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "Huluti";
     repo = "Coulr";
     tag = version;
-    hash = "sha256-1xnL5AWl/rLQu3i9m6uxbS4QT+690hmEW8kYTwkg7Gw=";
+    hash = "sha256-ATKD2PmNz8QRIqGHEuNNe8ZGjcvAU8qpqQtXWR2JBSA=";
   };
 
   nativeBuildInputs = [
