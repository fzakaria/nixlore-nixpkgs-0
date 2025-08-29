From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/68] python312Packages.mypy-boto3-ssm-sap: 1.40.0 -> 1.40.20
Date: Fri, 29 Aug 2025 10:15:30 +0000
Message-ID: <438208.patch.7e139ec2d95d@nixpkgs.nixlore.dev>
In-Reply-To: <438208@nixpkgs.nixlore.dev>
References: <438208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438208/commits/7e139ec2d95dbc106800550ad45970e69066f12d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9f09d4ca64c6..1c807799831c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1305,8 +1305,8 @@ rec {
       "sha256-EX4a0R3N6pWZpybsRofvsZ7Z5eQCu7eczEOHyr2S+h4=";
 
   mypy-boto3-ssm-sap =
-    buildMypyBoto3Package "ssm-sap" "1.40.0"
-      "sha256-4LZCntV/BRG+/Y6/hWPgeuFP7anx7HjsC1OMHZXgg+0=";
+    buildMypyBoto3Package "ssm-sap" "1.40.20"
+      "sha256-IHBV71mK16u4EEiQddrEOEWIB4mIAjo6wyZronw8+2w=";
 
   mypy-boto3-sso =
     buildMypyBoto3Package "sso" "1.40.0"
