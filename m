From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stasis: fix build with system sqlite
Date: Tue, 10 Nov 2026 20:21:10 +0000
Message-ID: <586366.patch.858930ee3b57@nixpkgs.nixlore.dev>
In-Reply-To: <586366@nixpkgs.nixlore.dev>
References: <586366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586366/commits/858930ee3b57f9aae93a6005c8f39fa8e8e613e0
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stasis/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/stasis/package.nix b/pkgs/by-name/st/stasis/package.nix
index d51343fcb9c2..e2319ed852da 100644
--- a/pkgs/by-name/st/stasis/package.nix
+++ b/pkgs/by-name/st/stasis/package.nix
@@ -8,6 +8,7 @@
   wayland-protocols,
   dbus,
   pkg-config,
+  sqlite,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stasis";
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wayland
     wayland-protocols
     dbus
+    sqlite
   ];
 
   #There are no tests
