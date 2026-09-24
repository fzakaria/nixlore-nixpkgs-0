From: "Yang, Bo" <yang-bo@yang-bo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timekpr: add libayatana-appindicator to buildInputs
Date: Thu, 24 Sep 2026 02:33:15 +0000
Message-ID: <566381.patch.066b86dd8fe3@nixpkgs.nixlore.dev>
In-Reply-To: <566381@nixpkgs.nixlore.dev>
References: <566381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566381/commits/066b86dd8fe315c424e08329ac72c469d274495e
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the timekpr status icon by adding the Ayatana AppIndicator runtime dependency.

Assisted-by: GitHub Copilot (Auto)
---
 pkgs/by-name/ti/timekpr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
index 9cb5bfdc183a..e730c482b8d7 100644
--- a/pkgs/by-name/ti/timekpr/package.nix
+++ b/pkgs/by-name/ti/timekpr/package.nix
@@ -4,6 +4,7 @@
   glib,
   gobject-introspection,
   gtk3,
+  libayatana-appindicator,
   lib,
   python3Packages,
   sound-theme-freedesktop,
@@ -24,6 +25,7 @@ python3Packages.buildPythonApplication rec {
   buildInputs = [
     glib
     gtk3
+    libayatana-appindicator
   ];
 
   nativeBuildInputs = [
