From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devhelp: fix homepage
Date: Sat, 14 Nov 2026 00:25:37 +0000
Message-ID: <587908.patch.78879a6d08ea@nixpkgs.nixlore.dev>
In-Reply-To: <587908@nixpkgs.nixlore.dev>
References: <587908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587908/commits/78879a6d08eae243153cc127d862e62ae9a41262
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous URL returns HTTP 404.
---
 pkgs/by-name/de/devhelp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/devhelp/package.nix b/pkgs/by-name/de/devhelp/package.nix
index 61cb0dfca537..886e612c400f 100644
--- a/pkgs/by-name/de/devhelp/package.nix
+++ b/pkgs/by-name/de/devhelp/package.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "API documentation browser for GNOME";
     mainProgram = "devhelp";
-    homepage = "https://apps.gnome.org/Devhelp/";
+    homepage = "https://gitlab.gnome.org/Archive/devhelp";
     changelog = "https://gitlab.gnome.org/GNOME/devhelp/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.gnome ];
