From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] python3Packages.mypy-boto3-inspector2: 1.44.7 -> 1.44.8
Date: Sat, 21 Nov 2026 17:58:56 +0000
Message-ID: <591392.patch.1dc66c4f3e71@nixpkgs.nixlore.dev>
In-Reply-To: <591392@nixpkgs.nixlore.dev>
References: <591392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591392/commits/1dc66c4f3e71e0f512babf5dd3253afbe182ab73
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 1f4bb5be30f2..324be43f73bd 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -622,8 +622,8 @@ in
       "sha256-vb/GJXHTedWJecZWILJzAObi5GCpLRnSuu0MmQcx51o=";
 
   mypy-boto3-inspector2 =
-    buildMypyBoto3Package "inspector2" "1.44.7"
-      "sha256-6YTdjzdNZk6Klby1ohOlWoRiZfVYWy5Lbp+A8BH//rA=";
+    buildMypyBoto3Package "inspector2" "1.44.8"
+      "sha256-zVgAHQ9l8LTWigC+dBR2LwTddjMRzuBs7VX3NB5ymL8=";
 
   mypy-boto3-internetmonitor =
     buildMypyBoto3Package "internetmonitor" "1.44.0"
