From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.mypy-boto3-quicksight: 1.44.15 -> 1.44.19
Date: Sat, 05 Dec 2026 10:28:51 +0000
Message-ID: <597879.patch.2a3a9e159af2@nixpkgs.nixlore.dev>
In-Reply-To: <597879@nixpkgs.nixlore.dev>
References: <597879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597879/commits/2a3a9e159af2c8fc978c0696aab55316cf593a14
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f2b50ecfbfcb..77534db2bd12 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1070,8 +1070,8 @@ in
       "sha256-YrrEKl3aGz//5Z5JGapHhWtk6hBXQ4cuRQmLqGYztzg=";
 
   mypy-boto3-quicksight =
-    buildMypyBoto3Package "quicksight" "1.44.15"
-      "sha256-wjx9/91I3xpyWnBMGCPTmrVSXHLRzUDQHlCp9gfm3p0=";
+    buildMypyBoto3Package "quicksight" "1.44.19"
+      "sha256-vvRpgW0xdi8x8ThcqrBl2Ik4Q44q1VO6/g897YSZMCc=";
 
   mypy-boto3-ram =
     buildMypyBoto3Package "ram" "1.44.0"
