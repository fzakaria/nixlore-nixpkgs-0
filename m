From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] ags_1: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:13 +0000
Message-ID: <558890.patch.3ad6957249d8@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/3ad6957249d8a70ca415cd7d6332510ef5f94760
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/ags_1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/ags_1/package.nix b/pkgs/by-name/ag/ags_1/package.nix
index c2c53e7ac99e..a85aa32ad2e9 100644
--- a/pkgs/by-name/ag/ags_1/package.nix
+++ b/pkgs/by-name/ag/ags_1/package.nix
@@ -14,7 +14,7 @@
   libsoup_3,
   networkmanager,
   upower,
-  typescript,
+  typescript_5,
   wrapGAppsHook3,
   linux-pam,
   nix-update-script,
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
     pkg-config
     gjs
     gobject-introspection
-    typescript
+    typescript_5
     wrapGAppsHook3
   ];
 
