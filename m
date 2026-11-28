From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.alibabacloud-tea-openapi: 0.4.7 -> 0.4.8
Date: Sat, 28 Nov 2026 08:54:29 +0000
Message-ID: <594506.patch.9611b96282c0@nixpkgs.nixlore.dev>
In-Reply-To: <594506@nixpkgs.nixlore.dev>
References: <594506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594506/commits/9611b96282c0829bcf0d4b66cf524a4aedaadf96
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-tea-openapi/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix b/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
index 11bc8512ff51..609b5b3e62ec 100644
--- a/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-tea-openapi";
-  version = "0.4.7";
+  version = "0.4.8";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_tea_openapi";
     inherit (finalAttrs) version;
-    hash = "sha256-9DIiguR5P10TqlKMoebLZh255/VB01UB1u7XPqxFRtU=";
+    hash = "sha256-B6emOfoBG1sHcTmidEHmosLQ6Uw57MF0UJbmFA9urkg=";
   };
 
   pythonRelaxDeps = [ "cryptography" ];
