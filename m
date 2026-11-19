From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zigpy-ziggurat: 1.2.1 -> 1.2.2
Date: Thu, 19 Nov 2026 11:01:58 +0000
Message-ID: <590360.patch.a9dc3815d557@nixpkgs.nixlore.dev>
In-Reply-To: <590360@nixpkgs.nixlore.dev>
References: <590360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590360/commits/a9dc3815d557d6ac562400149c1a2fd6423c0df2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy-ziggurat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-ziggurat/default.nix b/pkgs/development/python-modules/zigpy-ziggurat/default.nix
index f5df9cb827d5..08193d94361a 100644
--- a/pkgs/development/python-modules/zigpy-ziggurat/default.nix
+++ b/pkgs/development/python-modules/zigpy-ziggurat/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zigpy-ziggurat";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy-ziggurat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bZz4GpL5p1fdKSXiKfcOMh0nr//RaAQXC0dBXI5d7EM=";
+    hash = "sha256-Cb73mN4Ekmydpj4b1l7Mn5t4loZLmhWVEFA6j2t3TwM=";
   };
 
   postPatch = ''
