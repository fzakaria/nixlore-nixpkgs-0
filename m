From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gelly: fix build with system aws-lc
Date: Thu, 12 Nov 2026 03:32:00 +0000
Message-ID: <587005.patch.d2878d8b5cac@nixpkgs.nixlore.dev>
In-Reply-To: <587005@nixpkgs.nixlore.dev>
References: <587005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587005/commits/d2878d8b5cacf4a4052f6d97a4485db1d485c3c8
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gelly/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ge/gelly/package.nix b/pkgs/by-name/ge/gelly/package.nix
index 156ae1832723..a14f7454ff44 100644
--- a/pkgs/by-name/ge/gelly/package.nix
+++ b/pkgs/by-name/ge/gelly/package.nix
@@ -15,6 +15,7 @@
   bubblewrap,
   glycin-loaders,
   nix-update-script,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -50,6 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libadwaita
     libseccomp
     openssl
+    aws-lc
   ];
 
   # Adapted from upstream's `justfile`
