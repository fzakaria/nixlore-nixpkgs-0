From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysnooz: 0.11.0 -> 0.11.1
Date: Sat, 28 Nov 2026 12:53:07 +0000
Message-ID: <594560.patch.10acdb0b584e@nixpkgs.nixlore.dev>
In-Reply-To: <594560@nixpkgs.nixlore.dev>
References: <594560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594560/commits/10acdb0b584e3c39bd59e6cefe67918ccf6b11ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysnooz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysnooz/default.nix b/pkgs/development/python-modules/pysnooz/default.nix
index 996d8e7f4b5a..7a9f1f7a976e 100644
--- a/pkgs/development/python-modules/pysnooz/default.nix
+++ b/pkgs/development/python-modules/pysnooz/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pysnooz";
-  version = "0.11.0";
+  version = "0.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AustinBrunkhorst";
     repo = "pysnooz";
     tag = "v${version}";
-    hash = "sha256-sJ2/miVwRH2ggnFi3tLp3trrNJNIiKx66fYJKyuWMx4=";
+    hash = "sha256-es8yUsRZQMRFNX+DDtZqPtis4veYKeRA5w4BcgzHBK0=";
   };
 
   postPatch = ''
