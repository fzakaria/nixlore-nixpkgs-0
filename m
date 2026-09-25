From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspcud: fix license
Date: Fri, 25 Sep 2026 11:15:16 +0000
Message-ID: <566814.patch.b341ee38ccd0@nixpkgs.nixlore.dev>
In-Reply-To: <566814@nixpkgs.nixlore.dev>
References: <566814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566814/commits/b341ee38ccd050cf5de13822733fd45d4787267c
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/as/aspcud/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/aspcud/package.nix b/pkgs/by-name/as/aspcud/package.nix
index 5d83cc86be8c..6ea1d69aa2c3 100644
--- a/pkgs/by-name/as/aspcud/package.nix
+++ b/pkgs/by-name/as/aspcud/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://potassco.org/aspcud/";
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.hakuch ];
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.mit;
   };
 })
