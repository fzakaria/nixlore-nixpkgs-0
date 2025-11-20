From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python312Packages.mypy-boto3-elbv2: 1.40.73 -> 1.41.0
Date: Thu, 20 Nov 2025 13:42:32 +0000
Message-ID: <463479.patch.5601258c04be@nixpkgs.nixlore.dev>
In-Reply-To: <463479@nixpkgs.nixlore.dev>
References: <463479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463479/commits/5601258c04bef778f0374cefa4459618cfd88f72
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 38bde48e82c3..4a646eab115f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -494,8 +494,8 @@ in
       "sha256-Qxp3B2PJ/RKE+n4gUxnalGIVqkdB8Ta/zHyJ5lvtflM=";
 
   mypy-boto3-elbv2 =
-    buildMypyBoto3Package "elbv2" "1.40.73"
-      "sha256-tOq1qNEVMNj1jCTDj5Io+si/PdPQnXfD8ukbe+m2dFA=";
+    buildMypyBoto3Package "elbv2" "1.41.0"
+      "sha256-k6hbyZO+uRTIbGiNxm87Ybc7i9LCQ6CIrZj1nCg/KNk=";
 
   mypy-boto3-emr =
     buildMypyBoto3Package "emr" "1.40.64"
