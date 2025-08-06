From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python312Packages.mypy-boto3-lightsail: 1.40.0 -> 1.40.1
Date: Wed, 06 Aug 2025 18:01:14 +0000
Message-ID: <431521.patch.92cccc1ae58b@nixpkgs.nixlore.dev>
In-Reply-To: <431521@nixpkgs.nixlore.dev>
References: <431521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431521/commits/92cccc1ae58b0fb92dc96e66663dce3740436acf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 310774ca422f..fe646866bb67 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -802,8 +802,8 @@ rec {
       "sha256-Skch80b9xDgcLwq2CGrS8xEhKZPEMJGT6qB9f0Z5XwY=";
 
   mypy-boto3-lightsail =
-    buildMypyBoto3Package "lightsail" "1.40.0"
-      "sha256-uUQ1OmrXriVMWYxXneBusgAGW69GqWH+46NNesBVFus=";
+    buildMypyBoto3Package "lightsail" "1.40.1"
+      "sha256-1+1UINrLuBwQrBxgjLWI4xJF7GiQDiHI6OjB6Kkct+Y=";
 
   mypy-boto3-location =
     buildMypyBoto3Package "location" "1.40.0"
