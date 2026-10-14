From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.navbar-card: 1.6.1 -> 1.7.1
Date: Wed, 14 Oct 2026 21:59:42 +0000
Message-ID: <574167.patch.30a74a5e1dc7@nixpkgs.nixlore.dev>
In-Reply-To: <574167@nixpkgs.nixlore.dev>
References: <574167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574167/commits/30a74a5e1dc7ff563a220315976a689b8c4f7671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/navbar-card/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
index a737c973cb2c..d276bbca49ea 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "navbar-card";
-  version = "1.6.1";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "joseluis9595";
     repo = "lovelace-navbar-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i8kVS09HAZwzhZKjfCGnuva0W8XedZ9M4kmGRHc1bFk=";
+    hash = "sha256-v0WWdycg9HBnUVAncGFnrTBb1Q0qVyfk0N2O9jaS6O0=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash = "sha256-By1ZTJ+cZO+vhs0BL8HSu36k+dvG0WPRnuUwIoaclnw=";
+    outputHash = "sha256-dYeWdDcwqk7U1o7xay7ZTabLQaqV8cAiqYA+sXb0FxI=";
     outputHashMode = "recursive";
   };
 
