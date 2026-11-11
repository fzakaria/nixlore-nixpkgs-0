From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.mypy-boto3-ivs: 1.43.121 -> 1.44.0
Date: Wed, 11 Nov 2026 00:07:22 +0000
Message-ID: <586486.patch.f09bf339b110@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/f09bf339b110be33d9dbabdc8d3686b092395832
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3df34d8f5af0..c82479f05fac 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -694,8 +694,8 @@ in
       "sha256-5z0GWM0k3bBKTag312rNkOp1rbfsRV/Ss4C9pC9sRMA=";
 
   mypy-boto3-ivs =
-    buildMypyBoto3Package "ivs" "1.43.121"
-      "sha256-OsWBu70u3ajmnu0Tds3/XY7zFvXdf7XKTQtaoReBdOg=";
+    buildMypyBoto3Package "ivs" "1.44.0"
+      "sha256-QCz9pT5pRK/+J01m6z+1vIyOe/zpM4Ud9gxIjjkE6Ys=";
 
   mypy-boto3-ivs-realtime =
     buildMypyBoto3Package "ivs-realtime" "1.43.118"
