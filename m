From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jrl-cmakemodules: 2.3.0 -> 2.4.0
Date: Sun, 15 Nov 2026 03:41:26 +0000
Message-ID: <588458.patch.862c4d5e09f0@nixpkgs.nixlore.dev>
In-Reply-To: <588458@nixpkgs.nixlore.dev>
References: <588458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588458/commits/862c4d5e09f0bf0cd33b23994ed9d61cf7cacc59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jrl-cmakemodules/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
index 9250517624a0..2c6bce70e0e2 100644
--- a/pkgs/by-name/jr/jrl-cmakemodules/package.nix
+++ b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
@@ -36,7 +36,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jrl-cmakemodules";
-  version = "2.3.0";
+  version = "2.4.0";
 
   __structuredAttrs = true;
   srictDeps = true;
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jrl-umi3218";
     repo = "jrl-cmakemodules";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PjEE/JIb6gegW5fqKiFgN0th8Fi58Pe0u5qrdIz2Rm8=";
+    hash = "sha256-PX4umhwIXEJqFbvhYZM1WqiPqZ8RJgvFvtroxGDg9mU=";
   };
 
   nativeBuildInputs = [ cmake ];
