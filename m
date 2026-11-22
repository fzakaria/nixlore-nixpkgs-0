From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unified-memory-framework: 1.3.0 -> 1.3.1
Date: Sun, 22 Nov 2026 17:57:38 +0000
Message-ID: <591798.patch.9868dc1596cf@nixpkgs.nixlore.dev>
In-Reply-To: <591798@nixpkgs.nixlore.dev>
References: <591798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591798/commits/9868dc1596cf3477475c0a091134e14bfe9fcffc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unified-memory-framework/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
index f62a04f56286..e01cb9504b4a 100644
--- a/pkgs/by-name/un/unified-memory-framework/package.nix
+++ b/pkgs/by-name/un/unified-memory-framework/package.nix
@@ -24,7 +24,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "unified-memory-framework";
-  version = "1.3.0";
+  version = "1.3.1";
 
   nativeBuildInputs = [
     cmake
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "oneapi-src";
     repo = "unified-memory-framework";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yMFKUUS05obXTI0T3G1QYtT+hbjdjY18BuYueOtRjco=";
+    hash = "sha256-5R5K/Mi7H5sycg+NRdo0QiDHdNH9GQnmggtn0IvNO7Q=";
   };
 
   strictDeps = true;
