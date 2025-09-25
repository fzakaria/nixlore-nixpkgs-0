From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dracula-theme: 4.0.0-unstable-2025-09-09 -> 4.0.0-unstable-2025-09-18
Date: Thu, 25 Sep 2025 07:27:14 +0000
Message-ID: <445964.patch.48bf83c9d6ed@nixpkgs.nixlore.dev>
In-Reply-To: <445964@nixpkgs.nixlore.dev>
References: <445964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445964/commits/48bf83c9d6eda820efd5823b9c9a94a4018ba426
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dracula-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/dracula-theme/package.nix b/pkgs/by-name/dr/dracula-theme/package.nix
index 9fb91e445244..2e2e1f0c5e96 100644
--- a/pkgs/by-name/dr/dracula-theme/package.nix
+++ b/pkgs/by-name/dr/dracula-theme/package.nix
@@ -8,7 +8,7 @@
 
 let
   themeName = "Dracula";
-  version = "4.0.0-unstable-2025-09-09";
+  version = "4.0.0-unstable-2025-09-18";
 in
 stdenvNoCC.mkDerivation {
   pname = "dracula-theme";
@@ -17,8 +17,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "dracula";
     repo = "gtk";
-    rev = "6e7f9679d5f0509f4d6a847729c5eb36f9b3467e";
-    hash = "sha256-leYLtwHTFIqcRaYOA/8J6+xwqnjF7hv85VV/hJc5pe8=";
+    rev = "ec0442da9551a4a71801dab101a38fd6972da649";
+    hash = "sha256-P6164Tl9C80QaUXmHaOX+OIRIQPKpwI8o9yiO+o5KNc=";
   };
 
   propagatedUserEnvPkgs = [
