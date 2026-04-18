From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.mypy-boto3-sts: 1.42.3 -> 1.42.91
Date: Sat, 18 Apr 2026 09:15:04 +0000
Message-ID: <511114.patch.0458bc3e7900@nixpkgs.nixlore.dev>
In-Reply-To: <511114@nixpkgs.nixlore.dev>
References: <511114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511114/commits/0458bc3e79003f2e953d2e02fa105e065a518534
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 20e04b13ba10..ef4cdde02b6a 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1326,8 +1326,8 @@ in
       "sha256-92jALXRmjt/8Ji99jF3304T/xKW+gV1Ix3/N+fmodJc=";
 
   mypy-boto3-sts =
-    buildMypyBoto3Package "sts" "1.42.3"
-      "sha256-OFfFuj86XAQX7cR/WtTkWJHjurwy1WxrJ8XUFn+fW6c=";
+    buildMypyBoto3Package "sts" "1.42.91"
+      "sha256-8i2gqRwZNEGSSqXiTFdKvnymyyExqQyut0JW+hSgaHg=";
 
   mypy-boto3-support =
     buildMypyBoto3Package "support" "1.42.3"
