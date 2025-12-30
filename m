From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.python-crfsuite: 0.9.11 -> 0.9.12
Date: Tue, 30 Dec 2025 00:32:59 +0000
Message-ID: <475186.patch.d25160aeedbd@nixpkgs.nixlore.dev>
In-Reply-To: <475186@nixpkgs.nixlore.dev>
References: <475186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475186/commits/d25160aeedbd3a59226747450c729e85ba08df91
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-crfsuite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-crfsuite/default.nix b/pkgs/development/python-modules/python-crfsuite/default.nix
index 5c062e50f607..e3531cf8d979 100644
--- a/pkgs/development/python-modules/python-crfsuite/default.nix
+++ b/pkgs/development/python-modules/python-crfsuite/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "python-crfsuite";
-  version = "0.9.11";
+  version = "0.9.12";
   format = "setuptools";
 
   src = fetchPypi {
     inherit version;
     pname = "python_crfsuite";
-    hash = "sha256-bv+WXKcFZzltgiyaNep0sPftsn2UcVJJl72r56baX1o=";
+    hash = "sha256-2zf8zDvY8MScKKdpfKecidZ7P9W/EZEihmFpJArExIA=";
   };
 
   preCheck = ''
