From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weaviate: add kamadorueda to maintainers
Date: Sat, 28 Nov 2026 02:59:27 +0000
Message-ID: <594440.patch.be2aab7e3ac3@nixpkgs.nixlore.dev>
In-Reply-To: <594440@nixpkgs.nixlore.dev>
References: <594440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594440/commits/be2aab7e3ac3980c3c45925e93edcadb7a850ccf
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/we/weaviate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weaviate/package.nix b/pkgs/by-name/we/weaviate/package.nix
index 627895179bf5..eaf17aa12706 100644
--- a/pkgs/by-name/we/weaviate/package.nix
+++ b/pkgs/by-name/we/weaviate/package.nix
@@ -36,6 +36,6 @@ buildGoModule (finalAttrs: {
     description = "ML-first vector search engine";
     homepage = "https://github.com/weaviate/weaviate";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
