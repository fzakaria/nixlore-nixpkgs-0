From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.mypy-boto3-cloudformation: 1.44.7 -> 1.44.15
Date: Tue, 01 Dec 2026 07:51:08 +0000
Message-ID: <595994.patch.6e80e912ff14@nixpkgs.nixlore.dev>
In-Reply-To: <595994@nixpkgs.nixlore.dev>
References: <595994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595994/commits/6e80e912ff1440e7b7c7c4cc892b7a1ba5008fe1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 48c0b0ea1327..4014342f75ff 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -223,8 +223,8 @@ in
       "sha256-sxA5hor4KNpFidS/POwwYnN+gC4XdKTCS6DkpPicatg=";
 
   mypy-boto3-cloudformation =
-    buildMypyBoto3Package "cloudformation" "1.44.7"
-      "sha256-KpBjrOrZ9N7hcQfE3OGQP/Ru08hiSHNDSMRv1kolMm4=";
+    buildMypyBoto3Package "cloudformation" "1.44.15"
+      "sha256-JAbPngFL3n99WIwsDe1CX6hMH1bNSUlaaEEcKh2JFpw=";
 
   mypy-boto3-cloudfront =
     buildMypyBoto3Package "cloudfront" "1.44.10"
