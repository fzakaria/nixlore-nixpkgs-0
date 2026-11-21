From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] python3Packages.mypy-boto3-network-firewall: 1.44.4 -> 1.44.8
Date: Sat, 21 Nov 2026 17:58:59 +0000
Message-ID: <591392.patch.bec4b07879fa@nixpkgs.nixlore.dev>
In-Reply-To: <591392@nixpkgs.nixlore.dev>
References: <591392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591392/commits/bec4b07879fa7dba4688daf16e6b13bf27506598
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3b38900f2b26..372c7ea267bb 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -946,8 +946,8 @@ in
       "sha256-Fl5yORK+/l0l+HLf9QhTCAEVvfCMiNcvXpEXQzgsCvU=";
 
   mypy-boto3-network-firewall =
-    buildMypyBoto3Package "network-firewall" "1.44.4"
-      "sha256-Czw5+Tl3x6jP8X9J2yVczCkJsjwJvrg+6VUR2uNXsX8=";
+    buildMypyBoto3Package "network-firewall" "1.44.8"
+      "sha256-lKzsPiAYMs1+qFynl8xNFYAjgpUcNrpSPdmtSZw0IDs=";
 
   mypy-boto3-networkmanager =
     buildMypyBoto3Package "networkmanager" "1.44.5"
