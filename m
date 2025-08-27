From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.html-text: 0.6.2 -> 0.7.0
Date: Wed, 27 Aug 2025 20:13:56 +0000
Message-ID: <437653.patch.ad3c20c39aea@nixpkgs.nixlore.dev>
In-Reply-To: <437653@nixpkgs.nixlore.dev>
References: <437653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437653/commits/ad3c20c39aeae893d93b57c5d326f591d14cd775
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/html-text/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html-text/default.nix b/pkgs/development/python-modules/html-text/default.nix
index 041614c8a439..5f049f1f0887 100644
--- a/pkgs/development/python-modules/html-text/default.nix
+++ b/pkgs/development/python-modules/html-text/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "html-text";
-  version = "0.6.2";
+  version = "0.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "zytedata";
     repo = "html-text";
     tag = version;
-    hash = "sha256-e9gkibQv8mn1Jbt77UmpauOeTqhJQhY9R5Sge/iYi+U=";
+    hash = "sha256-QLQcrd2lIrfR/2TAom8ANX7LNdfj/cQP+X2t2cjMgzU=";
   };
 
   build-system = [ setuptools ];
