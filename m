From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.mypy-boto3-kinesis-video-webrtc-storage: 1.43.0 -> 1.44.0
Date: Wed, 11 Nov 2026 00:07:34 +0000
Message-ID: <586486.patch.4b6342954812@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/4b63429548128c1449e31e92859b3e585eb3ec04
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 29dec4dcfbbc..d100fc40d378 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -742,8 +742,8 @@ in
       "sha256-SOP52gZ+NFqQ6f7ONcUDcrtPS4IxN2V6v4mn7n4a2EA=";
 
   mypy-boto3-kinesis-video-webrtc-storage =
-    buildMypyBoto3Package "kinesis-video-webrtc-storage" "1.43.0"
-      "sha256-a9G1wZpyLWHd1QM+ySCYs5RBZNGWJBttQhrrjTTb7v0=";
+    buildMypyBoto3Package "kinesis-video-webrtc-storage" "1.44.0"
+      "sha256-rzGwp49Q+H1KU7AW2LYYx1vNq0CGwwDhRUNh1H6KvLY=";
 
   mypy-boto3-kinesisanalytics =
     buildMypyBoto3Package "kinesisanalytics" "1.43.0"
