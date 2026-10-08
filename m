From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] python3Packages.mypy-boto3-fms: 1.43.0 -> 1.43.110
Date: Thu, 08 Oct 2026 05:40:48 +0000
Message-ID: <571617.patch.4b006e614920@nixpkgs.nixlore.dev>
In-Reply-To: <571617@nixpkgs.nixlore.dev>
References: <571617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571617/commits/4b006e614920a44cfd17ed726d2196184333ecb0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 12a2566eb6a2..9964d07cb282 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -539,8 +539,8 @@ in
       "sha256-r/8/UTc1qhymzpKf/F3hXQlA2tMZBwd4JmqCio6cFdc=";
 
   mypy-boto3-fms =
-    buildMypyBoto3Package "fms" "1.43.0"
-      "sha256-+MaSBJxS/iQ/6veTEuSoJY5vaSDAaXsaJwMyW00wqUA=";
+    buildMypyBoto3Package "fms" "1.43.110"
+      "sha256-w1w/zCNTqncZGxswLIfTVO2PeK3ONnCsq7Th1vPbXhA=";
 
   mypy-boto3-forecast =
     buildMypyBoto3Package "forecast" "1.43.0"
