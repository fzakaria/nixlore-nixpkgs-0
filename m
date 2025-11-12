From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] python312Packages.mypy-boto3-medical-imaging: 1.40.54 -> 1.40.71
Date: Wed, 12 Nov 2025 19:40:41 +0000
Message-ID: <461026.patch.5cf85a1076c7@nixpkgs.nixlore.dev>
In-Reply-To: <461026@nixpkgs.nixlore.dev>
References: <461026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461026/commits/5cf85a1076c7ea5e90c84e934257291576c877d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 55f833ca4576..66afdc47dc17 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -893,8 +893,8 @@ in
       "sha256-uluvMcbKZz3KA0V7KMEGbRr9CVYIPDhGTTY5oJHjHic=";
 
   mypy-boto3-medical-imaging =
-    buildMypyBoto3Package "medical-imaging" "1.40.54"
-      "sha256-pDcksj0s3L+AKKXDe9fmcYxDdQDa5uVdbtJLGSvW0X0=";
+    buildMypyBoto3Package "medical-imaging" "1.40.71"
+      "sha256-+hrKUqp4c6sQj3aaT/MXPHsBC2r/chOeWwcCMPjvW+k=";
 
   mypy-boto3-memorydb =
     buildMypyBoto3Package "memorydb" "1.40.54"
