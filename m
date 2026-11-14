From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devhelp: update `meta.changelog`
Date: Sat, 14 Nov 2026 00:25:38 +0000
Message-ID: <587908.patch.d7b510bf2f36@nixpkgs.nixlore.dev>
In-Reply-To: <587908@nixpkgs.nixlore.dev>
References: <587908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587908/commits/d7b510bf2f36b2f87f8f9011c26689a0b6d5847c
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repository was moved to https://gitlab.gnome.org/Archive/devhelp.
---
 pkgs/by-name/de/devhelp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/devhelp/package.nix b/pkgs/by-name/de/devhelp/package.nix
index 886e612c400f..0bb0866b4d50 100644
--- a/pkgs/by-name/de/devhelp/package.nix
+++ b/pkgs/by-name/de/devhelp/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "API documentation browser for GNOME";
     mainProgram = "devhelp";
     homepage = "https://gitlab.gnome.org/Archive/devhelp";
-    changelog = "https://gitlab.gnome.org/GNOME/devhelp/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
+    changelog = "https://gitlab.gnome.org/Archive/devhelp/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.linux;
