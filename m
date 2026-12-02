From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.mypy-boto3-drs: 1.44.0 -> 1.44.16
Date: Wed, 02 Dec 2026 07:59:01 +0000
Message-ID: <596471.patch.1ca7a9b54bb8@nixpkgs.nixlore.dev>
In-Reply-To: <596471@nixpkgs.nixlore.dev>
References: <596471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596471/commits/1ca7a9b54bb8a45f483653f299c02716e45b3c6e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 939088b93717..d3ff359c25f2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -423,8 +423,8 @@ in
       "sha256-CnZV3A9UbznjvjtYIqBaES/vjeALzH+I20ul0018NqA=";
 
   mypy-boto3-drs =
-    buildMypyBoto3Package "drs" "1.44.0"
-      "sha256-PGVZDTpXHWzJJRQRynT8yW6YtUIXVpl01P+CFcTilNA=";
+    buildMypyBoto3Package "drs" "1.44.16"
+      "sha256-3fsCR/VKlRei3CydUcSl5HVsCZZZGZ+xN+asrBlzMkM=";
 
   mypy-boto3-ds =
     buildMypyBoto3Package "ds" "1.44.1"
