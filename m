From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faircamp: fix build with system zstd
Date: Tue, 10 Nov 2026 16:51:03 +0000
Message-ID: <586252.patch.8e9338f1babd@nixpkgs.nixlore.dev>
In-Reply-To: <586252@nixpkgs.nixlore.dev>
References: <586252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586252/commits/8e9338f1babd14b090cf7406bdfe117bcb157bdf
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faircamp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fa/faircamp/package.nix b/pkgs/by-name/fa/faircamp/package.nix
index 4c7c462ee56f..4d7d8b17eb3f 100644
--- a/pkgs/by-name/fa/faircamp/package.nix
+++ b/pkgs/by-name/fa/faircamp/package.nix
@@ -11,6 +11,7 @@
   callPackage,
   testers,
   faircamp,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib
     libopus
     vips
+    zstd
   ];
 
   postInstall = ''
