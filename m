From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyfetch: 2.1.0 -> 2.1.1
Date: Sat, 07 Nov 2026 12:24:21 +0000
Message-ID: <584459.patch.1f2f15f372a7@nixpkgs.nixlore.dev>
In-Reply-To: <584459@nixpkgs.nixlore.dev>
References: <584459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584459/commits/1f2f15f372a7bda709249cd34444f20241fa0635
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyfetch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
index 517edd60530e..590452de888d 100644
--- a/pkgs/by-name/hy/hyfetch/package.nix
+++ b/pkgs/by-name/hy/hyfetch/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyfetch";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "hykilpikonna";
     repo = "hyfetch";
     tag = finalAttrs.version;
-    hash = "sha256-/aOVgl93n9IL5lDzY1REg88BXhlqtDDjrZnkD4rQ9aw=";
+    hash = "sha256-QvBb0G9CRCdjPjkYRV0oYfKevY78fkdXwL/J3+GLeBc=";
   };
 
-  cargoHash = "sha256-uTIzLY5H+zoCsC/YalA0ImnJ817KhU5sXHWkbvWEfVk=";
+  cargoHash = "sha256-gnsQRnJRrEMoiLoDSoLHELFPqP6xeChbJ6ygO48k7wE=";
 
   nativeBuildInputs = [
     installShellFiles
