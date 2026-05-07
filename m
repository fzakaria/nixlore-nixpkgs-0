From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pipe-rename: 1.6.6 -> 1.6.7
Date: Thu, 07 May 2026 11:57:40 +0000
Message-ID: <517647.patch.3e9692c5fe21@nixpkgs.nixlore.dev>
In-Reply-To: <517647@nixpkgs.nixlore.dev>
References: <517647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517647/commits/3e9692c5fe21ada311c67dc57ccacbcc66349ec4
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipe-rename/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pipe-rename/package.nix b/pkgs/by-name/pi/pipe-rename/package.nix
index 9c6001587b9e..26a3e1a0f173 100644
--- a/pkgs/by-name/pi/pipe-rename/package.nix
+++ b/pkgs/by-name/pi/pipe-rename/package.nix
@@ -9,15 +9,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pipe-rename";
-  version = "1.6.6";
+  version = "1.6.7";
 
   src = fetchCrate {
     pname = "pipe-rename";
     inherit (finalAttrs) version;
-    hash = "sha256-eZldAhqmoIkNZaI6r31hI43KCPDDeWk3fKpY3/BaUQE=";
+    hash = "sha256-9Pub+OCN+PiKHfCxflwkHp6JNSB8AqAtKsNTlAsANbA=";
   };
 
-  cargoHash = "sha256-9xOL8qtUha4dL7V+GC8TnPGjBprKADqzIwOqqMyPB5A=";
+  cargoHash = "sha256-oYJNiUIi/uYxzd9DfgBgEaEy3g32r44seI56ur9UMcc=";
 
   nativeCheckInputs = [ python3 ];
 
