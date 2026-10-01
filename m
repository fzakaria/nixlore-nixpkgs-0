From: "lethargii" <l.sevault@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "fix files formatting"
Date: Thu, 01 Oct 2026 08:48:30 +0000
Message-ID: <568950.patch.526cf9e87f3a@nixpkgs.nixlore.dev>
In-Reply-To: <568950@nixpkgs.nixlore.dev>
References: <568950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568950/commits/526cf9e87f3ad4b889257dafe14a9887d6a0e47f
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 03df6dfbd1d4692a771698b3cf9e0a8b715f46c7.
---
 pkgs/by-name/an/android-tv-remote/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-tv-remote/package.nix b/pkgs/by-name/an/android-tv-remote/package.nix
index 6dedec879009..895fdc7d3e45 100644
--- a/pkgs/by-name/an/android-tv-remote/package.nix
+++ b/pkgs/by-name/an/android-tv-remote/package.nix
@@ -14,6 +14,7 @@ python3.pkgs.buildPythonApplication rec {
   version = "1.1.3";
   pyproject = true;
 
+
   src = fetchFromGitHub {
     owner = "erenseymen";
     repo = "android-tv-remote";
@@ -21,9 +22,7 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-oGSDMGpOvIt1NFBx6g1dLtoCJBBQi+3Yl7g+XvIcRn8=";
   };
 
-  __structuredAttrs = true;
-
-  scrcpy-server = fetchurl {
+  scrcpy-server = fetchurl{
     url = "https://github.com/Genymobile/scrcpy/releases/download/v3.1/scrcpy-server-v3.1";
     hash = "sha256-lY8JRKYvI7HzOhbp6xSETBoEuILKF1pzjBbSPLIrhsA=";
   };
@@ -64,6 +63,7 @@ python3.pkgs.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+
   postInstall = ''
     # Les icônes sont installées par setup.py dans un chemin que GTK n' parcourt pas.
     # On les recopie dans hicolor, le thème de fallback.
