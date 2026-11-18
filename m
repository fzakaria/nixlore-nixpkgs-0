From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] f cel-expr-python
Date: Wed, 18 Nov 2026 14:43:42 +0000
Message-ID: <589941.patch.ec7748e8833f@nixpkgs.nixlore.dev>
In-Reply-To: <589941@nixpkgs.nixlore.dev>
References: <589941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589941/commits/ec7748e8833ffd85f430dc8ea8e50836228bc932
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cel-expr-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cel-expr-python/default.nix b/pkgs/development/python-modules/cel-expr-python/default.nix
index 3f25e1267f1b..1b7efc059be7 100644
--- a/pkgs/development/python-modules/cel-expr-python/default.nix
+++ b/pkgs/development/python-modules/cel-expr-python/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "The CEL Python runtime";
     homepage = "https://github.com/cel-expr/cel-python";
-    changelog = "https://github.com/cel-expr/cel-python/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/cel-expr/cel-python/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ erictapen ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
