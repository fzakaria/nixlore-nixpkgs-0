From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.mypy-boto3-iam: 1.44.7 -> 1.44.17
Date: Thu, 03 Dec 2026 07:52:19 +0000
Message-ID: <596949.patch.bb8bae9f505d@nixpkgs.nixlore.dev>
In-Reply-To: <596949@nixpkgs.nixlore.dev>
References: <596949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596949/commits/bb8bae9f505d35d45089a58fee6a95aa81d83772
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2a0ad2887af4..5415667d78d6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -602,8 +602,8 @@ in
       "sha256-3ebU3awqDP7MC30zPAQrzf1nR6IK80K+b1kUum6HcG0=";
 
   mypy-boto3-iam =
-    buildMypyBoto3Package "iam" "1.44.7"
-      "sha256-DW9yuaXJAuipt32jS2UKCNk96oFrFPzvSRSh7IU2QCA=";
+    buildMypyBoto3Package "iam" "1.44.17"
+      "sha256-lHQtqiRtDsPVIgBIv3qWRo3fRFEF50FQIgG+ySMoSuw=";
 
   mypy-boto3-identitystore =
     buildMypyBoto3Package "identitystore" "1.44.1"
