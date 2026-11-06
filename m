From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpraWithNvenc: 6.5.5 -> 6.5.6
Date: Fri, 06 Nov 2026 19:14:01 +0000
Message-ID: <584130.patch.cc0a54ba12cc@nixpkgs.nixlore.dev>
In-Reply-To: <584130@nixpkgs.nixlore.dev>
References: <584130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584130/commits/cc0a54ba12cc5a97842cdc89da626003c4950a52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 34804fc6299e..dc0707958e5f 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -104,7 +104,7 @@ let
 in
 effectiveBuildPythonApplication (finalAttrs: {
   pname = "xpra";
-  version = "6.5.5";
+  version = "6.5.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -112,7 +112,7 @@ effectiveBuildPythonApplication (finalAttrs: {
     owner = "Xpra-org";
     repo = "xpra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/QtrpTcVPCUzcPPTR5YXD9jhcZ2Qg6XZ1K3RGQ2XmVo=";
+    hash = "sha256-yp38k2uKDz+3Z/sh2qDY0u9Gp3c32DsWvs9y6QOb1XE=";
   };
 
   patches = [
