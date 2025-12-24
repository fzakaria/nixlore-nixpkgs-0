From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kitsas: reorder meta attributes
Date: Wed, 24 Dec 2025 12:08:24 +0000
Message-ID: <473836.patch.c79dc4af5593@nixpkgs.nixlore.dev>
In-Reply-To: <473836@nixpkgs.nixlore.dev>
References: <473836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473836/commits/c79dc4af55933a16a637b3c2342ae5fdfb529e04
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitsas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
index caae2094cce0..5c78377fdd3a 100644
--- a/pkgs/by-name/ki/kitsas/package.nix
+++ b/pkgs/by-name/ki/kitsas/package.nix
@@ -57,11 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   meta = {
-    homepage = "https://github.com/artoh/kitupiikki";
     description = "Accounting tool suitable for Finnish associations and small business";
+    homepage = "https://github.com/artoh/kitupiikki";
+    license = lib.licenses.gpl3Plus;
     mainProgram = "kitsas";
     maintainers = [ ];
-    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
   };
 })
