From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prime-server: add karlbeecken to maintainers
Date: Fri, 31 Jul 2026 11:44:33 +0000
Message-ID: <547724.patch.b5ebc835dfbd@nixpkgs.nixlore.dev>
In-Reply-To: <547724@nixpkgs.nixlore.dev>
References: <547724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547724/commits/b5ebc835dfbd8950f587f95e277fcb58fb1b634a
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prime-server/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prime-server/package.nix b/pkgs/by-name/pr/prime-server/package.nix
index c840bbea61e7..7224dae07643 100644
--- a/pkgs/by-name/pr/prime-server/package.nix
+++ b/pkgs/by-name/pr/prime-server/package.nix
@@ -56,7 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Non-blocking (web)server API for distributed computing and SOA based on zeromq";
     homepage = "https://github.com/kevinkreiser/prime_server";
     license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.Thra11 ];
+    maintainers = with lib.maintainers; [
+      Thra11
+      karlbeecken
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
