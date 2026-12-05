From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.mypy-boto3-medialive: 1.44.8 -> 1.44.19
Date: Sat, 05 Dec 2026 10:28:49 +0000
Message-ID: <597879.patch.ad02569ae99f@nixpkgs.nixlore.dev>
In-Reply-To: <597879@nixpkgs.nixlore.dev>
References: <597879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597879/commits/ad02569ae99fd0fefb043cb9b0a2ebd03871b4f3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 866678be6a38..a1fb2194fc76 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -862,8 +862,8 @@ in
       "sha256-lLC6zPtzuSf7AGFLQepf9GnXhAGfwesip0B+jcAA6gE=";
 
   mypy-boto3-medialive =
-    buildMypyBoto3Package "medialive" "1.44.8"
-      "sha256-tWmIHptTmYND2+ueVGZOHsK5V7Rrcqk6HiXmI+miBNM=";
+    buildMypyBoto3Package "medialive" "1.44.19"
+      "sha256-mJ6viQAVzq7+Co3DehYSHUo7u7CFu8ePvQG6M5+rHLI=";
 
   mypy-boto3-mediapackage =
     buildMypyBoto3Package "mediapackage" "1.44.0"
