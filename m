From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] zotero: Add myself as maintainer
Date: Fri, 23 Jan 2026 15:16:51 +0000
Message-ID: <483099.patch.caf8f437191c@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/caf8f437191c159f9b607c71dcd3e8f335084ddb
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 3dbb4f71c767..1b87a1daf47c 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -303,6 +303,7 @@ buildNpmPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       atila
       justanotherariel
+      mynacol
     ];
   };
 })
