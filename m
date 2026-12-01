From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.mypy-boto3-quicksight: 1.44.9 -> 1.44.15
Date: Tue, 01 Dec 2026 07:51:13 +0000
Message-ID: <595994.patch.9ac3d47c1863@nixpkgs.nixlore.dev>
In-Reply-To: <595994@nixpkgs.nixlore.dev>
References: <595994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595994/commits/9ac3d47c18638435c514f744af036a8fb46b3241
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2eb0f7d7ed0b..fd1236b5a35d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1070,8 +1070,8 @@ in
       "sha256-YrrEKl3aGz//5Z5JGapHhWtk6hBXQ4cuRQmLqGYztzg=";
 
   mypy-boto3-quicksight =
-    buildMypyBoto3Package "quicksight" "1.44.9"
-      "sha256-+KwchP3EjVbXLoc6fIlJ1MC5euiv2oZSrba8iOJf5Ag=";
+    buildMypyBoto3Package "quicksight" "1.44.15"
+      "sha256-wjx9/91I3xpyWnBMGCPTmrVSXHLRzUDQHlCp9gfm3p0=";
 
   mypy-boto3-ram =
     buildMypyBoto3Package "ram" "1.44.0"
