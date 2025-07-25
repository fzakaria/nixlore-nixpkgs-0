From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcollectd: fix meta section
Date: Fri, 25 Jul 2025 15:14:07 +0000
Message-ID: <428370.patch.c8d8079757a1@nixpkgs.nixlore.dev>
In-Reply-To: <428370@nixpkgs.nixlore.dev>
References: <428370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428370/commits/c8d8079757a190de802d3897cfb9f6ab4af13069
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcollectd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kc/kcollectd/package.nix b/pkgs/by-name/kc/kcollectd/package.nix
index e8ad620b4df7..da386c80c712 100644
--- a/pkgs/by-name/kc/kcollectd/package.nix
+++ b/pkgs/by-name/kc/kcollectd/package.nix
@@ -47,11 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
     breeze-icons
   ]);
 
-  meta = with lib; {
+  meta = {
     description = "Graphical frontend to collectd";
     homepage = "https://www.antonioerusso.com/projects/kcollectd/";
-    maintainers = [ maintainers.symphorien ];
-    license = [ lib.licenses.gpl3Plus ];
+    maintainers = with lib.maintainers; [ symphorien ];
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     mainProgram = "kcollectd";
   };
