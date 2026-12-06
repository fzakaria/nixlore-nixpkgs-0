From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver-bin: 26.2.5.2 -> 26.3.0
Date: Sun, 06 Dec 2026 17:48:27 +0000
Message-ID: <598391.patch.d9e580231ccc@nixpkgs.nixlore.dev>
In-Reply-To: <598391@nixpkgs.nixlore.dev>
References: <598391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598391/commits/d9e580231ccc0b9e81a26425b4861e459e5d8912
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbeaver-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
index 78b654c43715..afb59dfe707a 100644
--- a/pkgs/by-name/db/dbeaver-bin/package.nix
+++ b/pkgs/by-name/db/dbeaver-bin/package.nix
@@ -19,7 +19,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dbeaver-bin";
-  version = "26.2.5.2";
+  version = "26.3.0";
 
   src =
     let
@@ -31,9 +31,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         aarch64-darwin = "macos-aarch64.dmg";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-MVqwLm5LsJ1v5DqxVs6yLe8dB02RFVh5W9Luj9wPS2s=";
-        aarch64-linux = "sha256-HNktjMt0Yfznh9NSWLvyQQT1BZhxvvI1xkRaXj6oQ6o=";
-        aarch64-darwin = "sha256-hKpe3Of3iqfJusggSVaWjL3G4ZQgilZUE0zLxuKa9g4=";
+        x86_64-linux = "sha256-PQZTpK+/D/x+eSfqeT8aWa+yRcSHArXbdXuD/ZY6AtU=";
+        aarch64-linux = "sha256-IUHJB/fUP0AjcO96wH/qjojH0F+OUzyz5QipDZVsCD8=";
+        aarch64-darwin = "sha256-A54Xq5YoMhHIpknaRhIDbzBf5Rl4yE5Pe/FxzJXsfto=";
       };
     in
     fetchurl {
