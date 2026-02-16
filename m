From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fatrop: update license
Date: Mon, 16 Feb 2026 17:29:30 +0000
Message-ID: <491103.patch.dada8c9e081c@nixpkgs.nixlore.dev>
In-Reply-To: <491103@nixpkgs.nixlore.dev>
References: <491103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491103/commits/dada8c9e081cf8c1f5b9c7db2869afe614f6df98
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatrop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fatrop/package.nix b/pkgs/by-name/fa/fatrop/package.nix
index 29c19cc89822..034683d77361 100644
--- a/pkgs/by-name/fa/fatrop/package.nix
+++ b/pkgs/by-name/fa/fatrop/package.nix
@@ -44,7 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Nonlinear optimal control problem solver that aims to be fast, support a broad class of optimal control problems and achieve a high numerical robustness";
     homepage = "https://github.com/meco-group/fatrop";
-    license = lib.licenses.lgpl3Only;
+    license = with lib.licenses; [
+      bsd2
+      epl20
+    ];
     maintainers = with lib.maintainers; [ nim65s ];
   };
 })
