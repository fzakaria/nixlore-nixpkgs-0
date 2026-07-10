From: "reo101" <pavel.atanasov2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] waytator: add reo101 as maintainer
Date: Fri, 10 Jul 2026 18:05:09 +0000
Message-ID: <540465.patch.b760c10522d6@nixpkgs.nixlore.dev>
In-Reply-To: <540465@nixpkgs.nixlore.dev>
References: <540465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540465/commits/b760c10522d68f6ddd7d18f86e5fd1f4de881918
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytator/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
index 8adeca46bb3e..6a2775c72726 100644
--- a/pkgs/by-name/wa/waytator/package.nix
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -48,7 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Screenshot annotator and lightweight image editor";
     license = lib.licenses.gpl3Plus;
     mainProgram = "waytator";
-    maintainers = with lib.maintainers; [ _74k1 ];
+    maintainers = with lib.maintainers; [
+      _74k1
+      reo101
+    ];
     platforms = lib.platforms.linux;
   };
 })
