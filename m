From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stump: fix build with system sqlite
Date: Wed, 11 Nov 2026 18:53:48 +0000
Message-ID: <586860.patch.e9f4e005f8b9@nixpkgs.nixlore.dev>
In-Reply-To: <586860@nixpkgs.nixlore.dev>
References: <586860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586860/commits/e9f4e005f8b9d97d4f19d305781ab46429cde408
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stump/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/stump/package.nix b/pkgs/by-name/st/stump/package.nix
index 95d1182d2a2d..51eef635cd05 100644
--- a/pkgs/by-name/st/stump/package.nix
+++ b/pkgs/by-name/st/stump/package.nix
@@ -16,6 +16,7 @@
   cacert,
   pkg-config,
   makeWrapper,
+  sqlite,
   nix-update-script,
   writableTmpDirAsHomeHook,
 }:
@@ -87,6 +88,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     glib
     gtk3
+    sqlite
     webkitgtk_4_1
   ];
 
