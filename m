From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] python3Packages.mypy-boto3-lightsail: 1.44.0 -> 1.44.2
Date: Fri, 13 Nov 2026 10:14:19 +0000
Message-ID: <587596.patch.d07574aa293e@nixpkgs.nixlore.dev>
In-Reply-To: <587596@nixpkgs.nixlore.dev>
References: <587596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587596/commits/d07574aa293e941b51c1c1b0f90ec4d70260b028
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2e224cdbd0b5..3e6541e7d2ee 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -798,8 +798,8 @@ in
       "sha256-I7d4pAN6Ce7w/+F2l7QiD6CXHJOv/HsasbqkoRXDIag=";
 
   mypy-boto3-lightsail =
-    buildMypyBoto3Package "lightsail" "1.44.0"
-      "sha256-eVFauEEWMPDC9ufdBW4GqLF/wsMxMkPGhaw+wgmRI/g=";
+    buildMypyBoto3Package "lightsail" "1.44.2"
+      "sha256-0XZRzHo1ohtnXbIDEE0/2lM10BGTCQJ7C5E13ZrAl3U=";
 
   mypy-boto3-location =
     buildMypyBoto3Package "location" "1.44.0"
