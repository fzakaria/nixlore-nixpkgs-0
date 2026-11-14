From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] evolution: add cpe information
Date: Sat, 14 Nov 2026 00:10:36 +0000
Message-ID: <587903.patch.674c3f37ea41@nixpkgs.nixlore.dev>
In-Reply-To: <587903@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903/commits/674c3f37ea41069fbaf90d46cc088791df2435e6
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evolution/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ev/evolution/package.nix b/pkgs/by-name/ev/evolution/package.nix
index b7a215cd4f33..dc044755a25b 100644
--- a/pkgs/by-name/ev/evolution/package.nix
+++ b/pkgs/by-name/ev/evolution/package.nix
@@ -153,6 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "evolution";
     teams = [ lib.teams.gnome ];
     license = lib.licenses.lgpl2Plus;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" finalAttrs.version;
     platforms = lib.platforms.linux;
   };
 })
