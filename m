From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python312Packages.mypy-boto3-cleanrooms: 1.40.0 -> 1.40.13
Date: Wed, 20 Aug 2025 10:13:03 +0000
Message-ID: <435217.patch.3e322c625e89@nixpkgs.nixlore.dev>
In-Reply-To: <435217@nixpkgs.nixlore.dev>
References: <435217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435217/commits/3e322c625e89313f4b2eae6e8bb0821642a2ddf2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 066a4cb6ded5..b56ae4c9591c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -210,8 +210,8 @@ rec {
       "sha256-4gZRcx2z2PJcm/q1X7Ufe8RAAyHNhPEawRiLBWeWC+A=";
 
   mypy-boto3-cleanrooms =
-    buildMypyBoto3Package "cleanrooms" "1.40.0"
-      "sha256-pb1knX+zPd5xbTx8ilHmnD3WZUOzmBbiIzvORb3P6XQ=";
+    buildMypyBoto3Package "cleanrooms" "1.40.13"
+      "sha256-KY5ybw74lvBMSJvMqNzJvgw4vuGHN13zo/gLV0ggCAw=";
 
   mypy-boto3-cloud9 =
     buildMypyBoto3Package "cloud9" "1.40.0"
