From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mypy-boto3-wafv2: 1.44.8 -> 1.44.12
Date: Thu, 26 Nov 2026 19:57:11 +0000
Message-ID: <593802.patch.7f2298aa79c3@nixpkgs.nixlore.dev>
In-Reply-To: <593802@nixpkgs.nixlore.dev>
References: <593802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593802/commits/7f2298aa79c3023004980fd95bff813a595ad54a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ee1fdc111a4b..9eab9076e51d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1394,8 +1394,8 @@ in
       "sha256-w9vJJlz7d/O/igNLx9lAb0uQBMxJaJt2Qq336nvfrBk=";
 
   mypy-boto3-wafv2 =
-    buildMypyBoto3Package "wafv2" "1.44.8"
-      "sha256-EN4jlCpAViWVd/pdfQvfxIYTcH6QiWS/mTrziw3Xi78=";
+    buildMypyBoto3Package "wafv2" "1.44.12"
+      "sha256-0tJldEZqeZdem9jVT6YX5+tKTp7nofx+RvRgqtgEoSY=";
 
   mypy-boto3-wellarchitected =
     buildMypyBoto3Package "wellarchitected" "1.44.4"
