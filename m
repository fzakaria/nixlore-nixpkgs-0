From: "theeasternfurry" <theeasternfurry@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] canon-capt: add theeasternfurry as maintainer
Date: Sun, 14 Jun 2026 14:50:28 +0000
Message-ID: <531675.patch.4969d7833c8c@nixpkgs.nixlore.dev>
In-Reply-To: <531675@nixpkgs.nixlore.dev>
References: <531675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531675/commits/4969d7833c8c230382085e811e3a4babd5a864b7
X-GitHub-Login: theeasternfurry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canon-capt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/canon-capt/package.nix b/pkgs/by-name/ca/canon-capt/package.nix
index 8f0abdb54ca1..c9476c366a89 100644
--- a/pkgs/by-name/ca/canon-capt/package.nix
+++ b/pkgs/by-name/ca/canon-capt/package.nix
@@ -66,7 +66,10 @@ stdenv.mkDerivation {
     description = "Community-driven driver for Canon CAPT-based printers";
     homepage = "https://github.com/mounaiban/captdriver";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ cryptoluks ];
+    maintainers = with lib.maintainers; [
+      cryptoluks
+      theeasternfurry
+    ];
     platforms = lib.platforms.linux;
   };
 }
