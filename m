From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mokuro: 0.2.4 -> 0.2.5
Date: Wed, 29 Jul 2026 09:48:12 +0000
Message-ID: <547033.patch.318d2405642b@nixpkgs.nixlore.dev>
In-Reply-To: <547033@nixpkgs.nixlore.dev>
References: <547033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547033/commits/318d2405642b16c78ef054271c874326d96ce726
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mokuro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mokuro/package.nix b/pkgs/by-name/mo/mokuro/package.nix
index 82a2039dbee0..1366b4d88034 100644
--- a/pkgs/by-name/mo/mokuro/package.nix
+++ b/pkgs/by-name/mo/mokuro/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mokuro";
-  version = "0.2.4";
+  version = "0.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kha-white";
     repo = "mokuro";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sd149KFgKuh7vyrtULrY+DKvvCC3+glifvSG2cgnz4w=";
+    hash = "sha256-p+xyYaYGg2G6LD2NfUJqGyYgAr2LZRCGjsTZPoX9Kuc=";
     fetchSubmodules = true;
   };
 
