From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] python312Packages.mypy-boto3-iotwireless: 1.40.59 -> 1.40.73
Date: Wed, 12 Nov 2025 19:40:51 +0000
Message-ID: <461026.patch.112011995437@nixpkgs.nixlore.dev>
In-Reply-To: <461026@nixpkgs.nixlore.dev>
References: <461026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461026/commits/112011995437d6d968c1017b387948c3ab230f1c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d8b218eb1ca3..795e5d4ad520 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -693,8 +693,8 @@ in
       "sha256-tJqYpF3z0HWRTHQmHjRyqnS3hCUxFUqsyScHnsiVnlA=";
 
   mypy-boto3-iotwireless =
-    buildMypyBoto3Package "iotwireless" "1.40.59"
-      "sha256-WRMIR9XalzsmchjDf2eH7tC9NA1Rr9rkAt07MPC+G44=";
+    buildMypyBoto3Package "iotwireless" "1.40.73"
+      "sha256-DTWmKTP7ntWL3eax3bY79eQ9ROLqv7jPVXetJbsGlhk=";
 
   mypy-boto3-ivs =
     buildMypyBoto3Package "ivs" "1.40.54"
