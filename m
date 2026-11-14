From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] gcab: add cpe information
Date: Sat, 14 Nov 2026 00:10:39 +0000
Message-ID: <587903.patch.5ea064f286a9@nixpkgs.nixlore.dev>
In-Reply-To: <587903@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903/commits/5ea064f286a97a32a2f51feb92b3113b70a69d58
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcab/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gc/gcab/package.nix b/pkgs/by-name/gc/gcab/package.nix
index 961dc2c9d970..1b391cb5efd9 100644
--- a/pkgs/by-name/gc/gcab/package.nix
+++ b/pkgs/by-name/gc/gcab/package.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "gcab";
     homepage = "https://gitlab.gnome.org/GNOME/gcab";
     license = lib.licenses.lgpl21Plus;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" finalAttrs.version;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.unix;
   };
