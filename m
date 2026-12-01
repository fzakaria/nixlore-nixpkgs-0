From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.mypy-boto3-ecr-public: 1.44.0 -> 1.44.15
Date: Tue, 01 Dec 2026 07:51:12 +0000
Message-ID: <595994.patch.96505905b549@nixpkgs.nixlore.dev>
In-Reply-To: <595994@nixpkgs.nixlore.dev>
References: <595994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595994/commits/96505905b549ccfe9dc09f7ffd154f96f2843c7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index eca64b51b904..2eb0f7d7ed0b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -455,8 +455,8 @@ in
       "sha256-jJQw3VLEznQWi2xyHDyyXr5mTFgN5p2iKXEBr0c0sWQ=";
 
   mypy-boto3-ecr-public =
-    buildMypyBoto3Package "ecr-public" "1.44.0"
-      "sha256-HjhqkX3noqy4XsquHNM3pRqx+fd7LjlDfEdSB2j1vjo=";
+    buildMypyBoto3Package "ecr-public" "1.44.15"
+      "sha256-W0i42zuDka5z6prwOta+Mq85XzA9sNsFOIjEw7XveFA=";
 
   mypy-boto3-ecs =
     buildMypyBoto3Package "ecs" "1.44.4"
