From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.serpent: 1.42 -> 1.43
Date: Thu, 04 Jun 2026 12:22:04 +0000
Message-ID: <527946.patch.c644c9239a9c@nixpkgs.nixlore.dev>
In-Reply-To: <527946@nixpkgs.nixlore.dev>
References: <527946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527946/commits/c644c9239a9c6973a27774b9d9ceeb2438fa3827
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/serpent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/serpent/default.nix b/pkgs/development/python-modules/serpent/default.nix
index c66747fc2cc1..27053586213c 100644
--- a/pkgs/development/python-modules/serpent/default.nix
+++ b/pkgs/development/python-modules/serpent/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "serpent";
-  version = "1.42";
+  version = "1.43";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jqCCsB+LoH7NdONKkRisRSG8RZSTjZErgIyJ8dpCVQY=";
+    hash = "sha256-YtwkL9TqKlAzn09aqvbsxVYF7nR3DX6yAx52DZCg0RQ=";
   };
 
   build-system = [ setuptools ];
