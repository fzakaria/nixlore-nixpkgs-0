From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sillytavern: Dropped wrvsrx as a maintainer
Date: Wed, 13 May 2026 22:00:35 +0000
Message-ID: <519934.patch.4fdbfec2849a@nixpkgs.nixlore.dev>
In-Reply-To: <519934@nixpkgs.nixlore.dev>
References: <519934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519934/commits/4fdbfec2849a49cf1cdf7d8629fb78bd829757d5
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sillytavern/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
index 01e40ecd85db..e08b664a902a 100644
--- a/pkgs/by-name/si/sillytavern/package.nix
+++ b/pkgs/by-name/si/sillytavern/package.nix
@@ -36,6 +36,6 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://docs.sillytavern.app/";
     mainProgram = "sillytavern";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.wrvsrx lib.maintainers.Notarin ];
+    maintainers = [ lib.maintainers.Notarin ];
   };
 })
