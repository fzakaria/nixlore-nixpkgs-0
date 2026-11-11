From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.mypy-boto3-importexport: 1.43.0 -> 1.44.0
Date: Wed, 11 Nov 2026 00:07:08 +0000
Message-ID: <586486.patch.a1b7471a35d9@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/a1b7471a35d9799007e78bbd397ebe45b7d9084e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index cd411764a8cc..158f64c10021 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -614,8 +614,8 @@ in
       "sha256-4gs5fy/X2T62xwe5XOi5n8WKTC3j0KnY/GJMDuuoz00=";
 
   mypy-boto3-importexport =
-    buildMypyBoto3Package "importexport" "1.43.0"
-      "sha256-UPfzmcKh+ZgETuak1eYRQEyKke20BW5q0Os62mj5D+E=";
+    buildMypyBoto3Package "importexport" "1.44.0"
+      "sha256-jFU3LB2Fcc0KY4duOc+8hDTHYOtSYz+x2Pnaef9Unf0=";
 
   mypy-boto3-inspector =
     buildMypyBoto3Package "inspector" "1.43.0"
