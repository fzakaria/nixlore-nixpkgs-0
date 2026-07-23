From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x11spice: switch to gtk3
Date: Thu, 23 Jul 2026 14:12:05 +0000
Message-ID: <544870.patch.a7eb5637613c@nixpkgs.nixlore.dev>
In-Reply-To: <544870@nixpkgs.nixlore.dev>
References: <544870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544870/commits/a7eb5637613ccb90915dcc8878463674a5d5b2f5
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk2 is being removed, issue #410814
---
 pkgs/by-name/x1/x11spice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x1/x11spice/package.nix b/pkgs/by-name/x1/x11spice/package.nix
index df02a65b80a7..dcc34f162c23 100644
--- a/pkgs/by-name/x1/x11spice/package.nix
+++ b/pkgs/by-name/x1/x11spice/package.nix
@@ -7,7 +7,7 @@
   libxcb-util,
   util-macros,
   libxcb,
-  gtk2,
+  gtk3,
   spice,
   spice-protocol,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     libxcb
     libxcb-util
     util-macros
-    gtk2
+    gtk3
     spice
     spice-protocol
   ];
