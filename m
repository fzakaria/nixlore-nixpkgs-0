From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.mypy-boto3-opensearch: 1.43.121 -> 1.43.127
Date: Tue, 10 Nov 2026 11:36:36 +0000
Message-ID: <586051.patch.82939681daa4@nixpkgs.nixlore.dev>
In-Reply-To: <586051@nixpkgs.nixlore.dev>
References: <586051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586051/commits/82939681daa4868776f055dd6319d80bd115cc87
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ebb68d487345..2a6a11d4f9cd 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -966,8 +966,8 @@ in
       "sha256-suAzwQBnbqikSkuyEbdAOyfW4QE8f+2WiWC8/gsvVwg=";
 
   mypy-boto3-opensearch =
-    buildMypyBoto3Package "opensearch" "1.43.121"
-      "sha256-rpOV0KoOHnSNG+8WSRhqM2aXhVdmMfCXrhykh8DwirA=";
+    buildMypyBoto3Package "opensearch" "1.43.127"
+      "sha256-KA/j4euxpKqiT2GhO0H5egpYpU8rpXgm0sfw1J/IHAI=";
 
   mypy-boto3-opensearchserverless =
     buildMypyBoto3Package "opensearchserverless" "1.43.118"
