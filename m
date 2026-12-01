From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.mypy-boto3-ecr: 1.44.5 -> 1.44.15
Date: Tue, 01 Dec 2026 07:51:11 +0000
Message-ID: <595994.patch.902aed67bec4@nixpkgs.nixlore.dev>
In-Reply-To: <595994@nixpkgs.nixlore.dev>
References: <595994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595994/commits/902aed67bec4dde0a3c694776e98558b153a4a43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index bb9448e6ba69..eca64b51b904 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -451,8 +451,8 @@ in
       "sha256-eC0hbSSUD70LUsUPkTuVdxD7m5dYFfcNVC59sFk5rsg=";
 
   mypy-boto3-ecr =
-    buildMypyBoto3Package "ecr" "1.44.5"
-      "sha256-jS49bc6hblk4KwARl7VM8hacm5mtLMqekwnNICS95hI=";
+    buildMypyBoto3Package "ecr" "1.44.15"
+      "sha256-jJQw3VLEznQWi2xyHDyyXr5mTFgN5p2iKXEBr0c0sWQ=";
 
   mypy-boto3-ecr-public =
     buildMypyBoto3Package "ecr-public" "1.44.0"
