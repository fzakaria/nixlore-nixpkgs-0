From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.cryptography: remove SuperSandro2000 as maintainer
Date: Tue, 07 Oct 2025 15:17:38 +0000
Message-ID: <449539.patch.0c6b081e66c1@nixpkgs.nixlore.dev>
In-Reply-To: <449539@nixpkgs.nixlore.dev>
References: <449539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449539/commits/0c6b081e66c17c90b65369c099073f47b22a4714
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per their request: https://github.com/NixOS/nixpkgs/pull/446515#discussion_r2385813367
---
 pkgs/development/python-modules/cryptography/default.nix | 5 +----
 pkgs/development/python-modules/cryptography/vectors.nix | 5 +----
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index ff97aec223ad..11f6406d4238 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -98,9 +98,6 @@ buildPythonPackage rec {
       bsd3
       psfl
     ];
-    maintainers = with maintainers; [
-      SuperSandro2000
-      mdaniels5757
-    ];
+    maintainers = with maintainers; [ mdaniels5757 ];
   };
 }
diff --git a/pkgs/development/python-modules/cryptography/vectors.nix b/pkgs/development/python-modules/cryptography/vectors.nix
index 9b962a886784..0a9a1a5d5894 100644
--- a/pkgs/development/python-modules/cryptography/vectors.nix
+++ b/pkgs/development/python-modules/cryptography/vectors.nix
@@ -33,9 +33,6 @@ buildPythonPackage rec {
       asl20
       bsd3
     ];
-    maintainers = with maintainers; [
-      SuperSandro2000
-      mdaniels5757
-    ];
+    maintainers = with maintainers; [ mdaniels5757 ];
   };
 }
