From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] phpPackages.imagick: cleanup
Date: Tue, 10 Feb 2026 09:54:48 +0000
Message-ID: <489024.patch.127574d8aead@nixpkgs.nixlore.dev>
In-Reply-To: <489024@nixpkgs.nixlore.dev>
References: <489024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489024/commits/127574d8aead795b547c6ecdab3abb4b32ac878d
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 624d04074e6ebcfa7889c33b1552a7f8d20ead7f)
---
 pkgs/development/php-packages/imagick/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/imagick/default.nix b/pkgs/development/php-packages/imagick/default.nix
index 0d009970abf4..da4366789909 100644
--- a/pkgs/development/php-packages/imagick/default.nix
+++ b/pkgs/development/php-packages/imagick/default.nix
@@ -10,7 +10,7 @@ buildPecl {
   pname = "imagick";
 
   version = "3.8.0";
-  sha256 = "sha256-vaZ0YchU8g1hBXgrdpxST8NziLddRIHZUWRNIWf/7sY=";
+  hash = "sha256-vaZ0YchU8g1hBXgrdpxST8NziLddRIHZUWRNIWf/7sY=";
 
   configureFlags = [ "--with-imagick=${imagemagick.dev}" ];
 
