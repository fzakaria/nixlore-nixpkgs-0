From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boost-histogram: 1.7.2 -> 1.8.1
Date: Fri, 07 Aug 2026 21:16:58 +0000
Message-ID: <550312.patch.1984969619e2@nixpkgs.nixlore.dev>
In-Reply-To: <550312@nixpkgs.nixlore.dev>
References: <550312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550312/commits/1984969619e2a51bcaa4603e89918b7413483064
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boost-histogram/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boost-histogram/default.nix b/pkgs/development/python-modules/boost-histogram/default.nix
index 3ee69a0dea7f..2b04a751713f 100644
--- a/pkgs/development/python-modules/boost-histogram/default.nix
+++ b/pkgs/development/python-modules/boost-histogram/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boost-histogram";
-  version = "1.7.2";
+  version = "1.8.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     repo = "boost-histogram";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-nDNSLpmQ3YOo/nEkHfvsE0l9yATzQnrlunX1qWupbLQ=";
+    hash = "sha256-pI+5KURd2YheV8TGNDxXS1QfwzSsti6h1U7E4Ds825c=";
   };
 
   nativeBuildInputs = [ cmake ];
