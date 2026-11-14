From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] epiphany: add cpe information
Date: Sat, 14 Nov 2026 00:10:34 +0000
Message-ID: <587903.patch.e450d910cd66@nixpkgs.nixlore.dev>
In-Reply-To: <587903@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903/commits/e450d910cd6671e77d21cf51cbe597b5c4736211
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epiphany/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 8faa02364a08..9b4fd136d583 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -116,6 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
       lib.teams.pantheon
     ];
     license = lib.licenses.gpl3Plus;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" finalAttrs.version;
     platforms = lib.platforms.linux;
   };
 })
