From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tokenspeed-triton: 3.8.10.post20260920 -> 3.9.10.post20261008
Date: Wed, 14 Oct 2026 10:53:23 +0000
Message-ID: <573967.patch.4f1bb1d96791@nixpkgs.nixlore.dev>
In-Reply-To: <573967@nixpkgs.nixlore.dev>
References: <573967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573967/commits/4f1bb1d96791e24ffb01f474199f3882b094359f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tokenspeed-triton/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tokenspeed-triton/default.nix b/pkgs/development/python-modules/tokenspeed-triton/default.nix
index 90de9eda745c..7daa0b533b16 100644
--- a/pkgs/development/python-modules/tokenspeed-triton/default.nix
+++ b/pkgs/development/python-modules/tokenspeed-triton/default.nix
@@ -20,7 +20,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "tokenspeed-triton";
-  version = "3.8.10.post20260920";
+  version = "3.9.10.post20261008";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "lightseekorg";
     repo = "triton";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IsPm9yrtTTAzjsrFAfZOLSthCHi8akUemv2jZI6SuVM=";
+    hash = "sha256-rYabt9T7eXH44qBGMyFeaDwkCR73galHrG2UoPBp3+0=";
   };
 
   postPatch = ''
