From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.wasmtime: add wasmtime maintainers
Date: Thu, 25 Jun 2026 20:22:27 +0000
Message-ID: <535388.patch.75dd5d573a2d@nixpkgs.nixlore.dev>
In-Reply-To: <535388@nixpkgs.nixlore.dev>
References: <535388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535388/commits/75dd5d573a2d17871448a879ecfbdc5cf43c9b49
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wasmtime/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wasmtime/default.nix b/pkgs/development/python-modules/wasmtime/default.nix
index 101243002bf9..b94fd417f7ba 100644
--- a/pkgs/development/python-modules/wasmtime/default.nix
+++ b/pkgs/development/python-modules/wasmtime/default.nix
@@ -85,6 +85,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/bytecodealliance/wasmtime-py";
     changelog = "https://github.com/bytecodealliance/wasmtime-py/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.WITH lib.licenses.asl20 lib.licenses.llvm-exception;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = [ lib.maintainers.fab ] ++ pkgs.wasmtime.meta.maintainers;
   };
 })
