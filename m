From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archivemount: 1b -> 1c
Date: Tue, 29 Sep 2026 00:49:48 +0000
Message-ID: <568066.patch.28c31b11a7a8@nixpkgs.nixlore.dev>
In-Reply-To: <568066@nixpkgs.nixlore.dev>
References: <568066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568066/commits/28c31b11a7a8b0b0d8afe2321d921190ae5d476c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archivemount/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/archivemount/package.nix b/pkgs/by-name/ar/archivemount/package.nix
index eeee1af090e3..d59c7cec26b6 100644
--- a/pkgs/by-name/ar/archivemount/package.nix
+++ b/pkgs/by-name/ar/archivemount/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "archivemount";
-  version = "1b";
+  version = "1c";
 
   src = fetchFromSourcehut {
     owner = "~nabijaczleweli";
     repo = "archivemount-ng";
     rev = finalAttrs.version;
-    hash = "sha256-QQeVr3kPLVX543PwM2jtMnVQgkEfiQd09hG9VQvqLng=";
+    hash = "sha256-xz0lz++80B/Hkxw52UkrhUe4BhCevKW/IHoD+O5dXLw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
