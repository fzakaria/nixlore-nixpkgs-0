From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fotema: fix build with system sqlite
Date: Tue, 10 Nov 2026 16:42:34 +0000
Message-ID: <586240.patch.86a4d44ebfeb@nixpkgs.nixlore.dev>
In-Reply-To: <586240@nixpkgs.nixlore.dev>
References: <586240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586240/commits/86a4d44ebfebe81a1eaaca1acd6e7f86edfb2365
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fotema/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/fotema/package.nix b/pkgs/by-name/fo/fotema/package.nix
index 3c95b9c44a89..8cbdd87aa8e1 100644
--- a/pkgs/by-name/fo/fotema/package.nix
+++ b/pkgs/by-name/fo/fotema/package.nix
@@ -25,6 +25,7 @@
   opencv,
   libseccomp,
   glycin-loaders,
+  sqlite,
 
   nix-update-script,
 }:
@@ -80,6 +81,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libseccomp
     libglycin.setupHook
     glycin-loaders
+    sqlite
   ];
 
   strictDeps = true;
