From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonvpn-gui: 4.13.1 -> 4.14.0
Date: Mon, 26 Jan 2026 19:16:05 +0000
Message-ID: <484122.patch.c8c9d5a713de@nixpkgs.nixlore.dev>
In-Reply-To: <484122@nixpkgs.nixlore.dev>
References: <484122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484122/commits/c8c9d5a713de8bb676ba90eaab079b7d51799d0d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ProtonVPN/proton-vpn-gtk-app/compare/v4.13.1...v4.14.0
---
 pkgs/by-name/pr/protonvpn-gui/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/protonvpn-gui/package.nix b/pkgs/by-name/pr/protonvpn-gui/package.nix
index bc28c29302b9..c6be55015285 100644
--- a/pkgs/by-name/pr/protonvpn-gui/package.nix
+++ b/pkgs/by-name/pr/protonvpn-gui/package.nix
@@ -6,26 +6,26 @@
   libappindicator-gtk3,
   libayatana-appindicator,
   libnotify,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   withIndicator ? true,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "protonvpn-gui";
-  version = "4.13.1";
+  version = "4.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-gtk-app";
     tag = "v${version}";
-    hash = "sha256-pfk7ttQp7nWpGWqBWny9VdSktpB7RoBJIcF/pF6gAfA=";
+    hash = "sha256-zmtx7lua1VsjRjtGYlkuT+u2rCJt7RQk8JRgVrLWVaM=";
   };
 
   nativeBuildInputs = [
     # Needed for the NM namespace
     gobject-introspection
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   buildInputs = [
