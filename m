From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] groonga: add anish as maintainer
Date: Thu, 24 Sep 2026 08:03:29 +0000
Message-ID: <566413.patch.56b893cf5f25@nixpkgs.nixlore.dev>
In-Reply-To: <566413@nixpkgs.nixlore.dev>
References: <566413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566413/commits/56b893cf5f25579352dc7552de02e7b3d98eddd6
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/gr/groonga/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/groonga/package.nix b/pkgs/by-name/gr/groonga/package.nix
index f7e1aaf8d8e0..521c923b8da7 100644
--- a/pkgs/by-name/gr/groonga/package.nix
+++ b/pkgs/by-name/gr/groonga/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     }";
     description = "Open-source fulltext search engine and column store";
     license = lib.licenses.lgpl21;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ anish ];
     platforms = lib.platforms.all;
     mainProgram = "groonga";
     longDescription = ''
