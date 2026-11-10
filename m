From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packetry: fix build with system libgit2
Date: Tue, 10 Nov 2026 23:30:44 +0000
Message-ID: <586465.patch.92ea06c31713@nixpkgs.nixlore.dev>
In-Reply-To: <586465@nixpkgs.nixlore.dev>
References: <586465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586465/commits/92ea06c317136737df0cb203f97e450fda26e9ed
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packetry/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
index b4d8de2d64fb..cf7f41d26513 100644
--- a/pkgs/by-name/pa/packetry/package.nix
+++ b/pkgs/by-name/pa/packetry/package.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   lib,
+  libgit2,
   stdenv,
   rustPlatform,
   gtk4,
@@ -35,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     gtk4
+    libgit2
     pango
   ];
 
