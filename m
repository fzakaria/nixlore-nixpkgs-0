From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-tea-openapi: 0.4.6 -> 0.4.7
Date: Fri, 13 Nov 2026 09:13:58 +0000
Message-ID: <587568.patch.b793a6c556f3@nixpkgs.nixlore.dev>
In-Reply-To: <587568@nixpkgs.nixlore.dev>
References: <587568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587568/commits/b793a6c556f313cbe3d9ac101ec692fa04e67240
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-tea-openapi/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix b/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
index 35b5483272e2..11bc8512ff51 100644
--- a/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-tea-openapi";
-  version = "0.4.6";
+  version = "0.4.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_tea_openapi";
     inherit (finalAttrs) version;
-    hash = "sha256-2vwyQBcS9bIcEtw9BbqIepGtFW2bSadmInn5/ZBSb7I=";
+    hash = "sha256-9DIiguR5P10TqlKMoebLZh255/VB01UB1u7XPqxFRtU=";
   };
 
   pythonRelaxDeps = [ "cryptography" ];
