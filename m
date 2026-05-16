From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dblab: add iamanaws as maintainer
Date: Sat, 16 May 2026 04:03:09 +0000
Message-ID: <520716.patch.18214137c3f7@nixpkgs.nixlore.dev>
In-Reply-To: <520716@nixpkgs.nixlore.dev>
References: <520716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520716/commits/18214137c3f7bf79f7428d1c55aab98e6bb383f8
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dblab/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dblab/package.nix b/pkgs/by-name/db/dblab/package.nix
index 957436713f42..e14c38a5e648 100644
--- a/pkgs/by-name/db/dblab/package.nix
+++ b/pkgs/by-name/db/dblab/package.nix
@@ -26,6 +26,6 @@ buildGoModule (finalAttrs: {
     description = "Database client every command line junkie deserves";
     homepage = "https://github.com/danvergara/dblab";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
   };
 })
