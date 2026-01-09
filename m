From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] part-db: adopt package
Date: Fri, 09 Jan 2026 13:49:42 +0000
Message-ID: <478418.patch.67a0eb79fa73@nixpkgs.nixlore.dev>
In-Reply-To: <478418@nixpkgs.nixlore.dev>
References: <478418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478418/commits/67a0eb79fa7385d362d01c504cd033e30010af03
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/part-db/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/part-db/package.nix b/pkgs/by-name/pa/part-db/package.nix
index 0e6cfe954c3b..0cf1b1cae224 100644
--- a/pkgs/by-name/pa/part-db/package.nix
+++ b/pkgs/by-name/pa/part-db/package.nix
@@ -92,7 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://docs.part-db.de/";
     changelog = "https://github.com/Part-DB/Part-DB-server/releases/tag/v${version}";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ felbinger ];
+    maintainers = with lib.maintainers; [
+      felbinger
+      oddlama
+    ];
     platforms = lib.platforms.linux;
   };
 })
